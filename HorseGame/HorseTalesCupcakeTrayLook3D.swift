import SceneKit
import UIKit

/// Soft HT CupcakeTray accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesCupcakeTrayLook3D {

    static func applyAll(on root: SCNNode) {
        addTrayBody(on: root)
        addTrayCups(on: root)
        addTraySprinkles(on: root)
        addTrayIcing(on: root)
        addTrayLiners(on: root)
        addTrayRack(on: root)
        addTrayCloth(on: root)
        addTrayCrumbs(on: root)
        addTrayBox(on: root)
        addTrayCherry(on: root)
        addTrayFloor(on: root)
        addTrayShadow(on: root)
        polishCupcakeTrayMaterials(on: root)
    }

    private static func addTrayBody(on root: SCNNode) {
        if root.childNode(withName: "htTrayBody", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTrayBody"
        let p = WorldCoords3D.place(.house)
        let t = GeometryKit3D.cupcakeTrayBody()
        t.position = SCNVector3(p.x - 0.6, 0.12, p.z - 1.1)
        group.addChildNode(t)
        root.addChildNode(group)
    }

    private static func addTrayCups(on root: SCNNode) {
        if root.childNode(withName: "htTrayCups", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTrayCups"
        let p = WorldCoords3D.place(.house)
        for i in 0..<6 {
            let c = GeometryKit3D.cupcakeTrayCup(index: i)
            c.position = SCNVector3(p.x - 0.8 + Float(i % 3) * 0.15, 0.18, p.z - 1.2 + Float(i / 3) * 0.15)
            group.addChildNode(c)
        }
        root.addChildNode(group)
    }

    private static func addTraySprinkles(on root: SCNNode) {
        if root.childNode(withName: "htTraySprinkles", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTraySprinkles"
        let p = WorldCoords3D.place(.house)
        for i in 0..<6 {
            let s = GeometryKit3D.cupcakeTraySprinkle(index: i)
            s.position = SCNVector3(p.x - 0.75 + Float(i) * 0.06, 0.25, p.z - 1.05)
            group.addChildNode(s)
        }
        root.addChildNode(group)
    }

    private static func addTrayIcing(on root: SCNNode) {
        if root.childNode(withName: "htTrayIcing", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTrayIcing"
        let p = WorldCoords3D.place(.house)
        let i = GeometryKit3D.cupcakeTrayIcing()
        i.position = SCNVector3(p.x - 0.35, 0.2, p.z - 1.0)
        group.addChildNode(i)
        root.addChildNode(group)
    }

    private static func addTrayLiners(on root: SCNNode) {
        if root.childNode(withName: "htTrayLiners", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTrayLiners"
        let p = WorldCoords3D.place(.house)
        for i in 0..<3 {
            let l = GeometryKit3D.cupcakeTrayLiner(index: i)
            l.position = SCNVector3(p.x - 0.4 + Float(i) * 0.1, 0.1, p.z - 0.95)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }

    private static func addTrayRack(on root: SCNNode) {
        if root.childNode(withName: "htTrayRack", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTrayRack"
        let p = WorldCoords3D.place(.house)
        let r = GeometryKit3D.cupcakeTrayRack()
        r.position = SCNVector3(p.x - 0.6, 0.05, p.z - 1.1)
        group.addChildNode(r)
        root.addChildNode(group)
    }

    private static func addTrayCloth(on root: SCNNode) {
        if root.childNode(withName: "htTrayCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTrayCloth"
        let p = WorldCoords3D.place(.house)
        let c = GeometryKit3D.cupcakeTrayCloth()
        c.position = SCNVector3(p.x - 0.6, 0.08, p.z - 1.1)
        group.addChildNode(c)
        root.addChildNode(group)
    }

    private static func addTrayCrumbs(on root: SCNNode) {
        if root.childNode(withName: "htTrayCrumbs", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTrayCrumbs"
        let p = WorldCoords3D.place(.house)
        for i in 0..<4 {
            let c = GeometryKit3D.cupcakeTrayCrumb(index: i)
            c.position = SCNVector3(p.x - 0.7 + Float(i) * 0.08, 0.09, p.z - 1.0)
            group.addChildNode(c)
        }
        root.addChildNode(group)
    }

    private static func addTrayBox(on root: SCNNode) {
        if root.childNode(withName: "htTrayBox", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTrayBox"
        let p = WorldCoords3D.place(.house)
        let b = GeometryKit3D.cupcakeTrayBox()
        b.position = SCNVector3(p.x - 0.95, 0.15, p.z - 1.0)
        group.addChildNode(b)
        root.addChildNode(group)
    }

    private static func addTrayCherry(on root: SCNNode) {
        if root.childNode(withName: "htTrayCherry", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTrayCherry"
        let p = WorldCoords3D.place(.house)
        let c = GeometryKit3D.cupcakeTrayCherry()
        c.position = SCNVector3(p.x - 0.65, 0.28, p.z - 1.15)
        group.addChildNode(c)
        root.addChildNode(group)
    }

    private static func addTrayFloor(on root: SCNNode) {
        if root.childNode(withName: "htTrayFloor", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTrayFloor"
        let p = WorldCoords3D.place(.house)
        let b = GeometryKit3D.cupcakeTrayFloor()
        b.position = SCNVector3(p.x - 0.6, 0.01, p.z - 1.1)
        group.addChildNode(b)
        root.addChildNode(group)
    }

    private static func addTrayShadow(on root: SCNNode) {
        if root.childNode(withName: "htTrayShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTrayShadow"
        let p = WorldCoords3D.place(.house)
        let sh = GeometryKit3D.cupcakeTrayShadow()
        sh.position = SCNVector3(p.x - 0.6, 0.005, p.z - 1.1)
        group.addChildNode(sh)
        root.addChildNode(group)
    }

    private static func polishCupcakeTrayMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
