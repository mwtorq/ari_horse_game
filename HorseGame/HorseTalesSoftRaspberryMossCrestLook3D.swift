import SceneKit
import UIKit

/// Soft HT SoftRaspberryMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftRaspberryMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addDoxBlooms(on: root)
        addDoxStems(on: root)
        addDoxLeaves(on: root)
        addDoxBees(on: root)
        addDoxDew(on: root)
        addDoxGrass(on: root)
        addDoxButterfly(on: root)
        addDoxStone(on: root)
        addDoxSoil(on: root)
        addDoxCloth(on: root)
        addDoxBase(on: root)
        addDoxShadow(on: root)
        polishSoftRaspberryMossCrestMaterials(on: root)
    }

    private static func addDoxBlooms(on root: SCNNode) {
        if root.childNode(withName: "htDoxBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDoxBlooms"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let b = GeometryKit3D.softRaspberryMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDoxStems(on root: SCNNode) {
        if root.childNode(withName: "htDoxStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDoxStems"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let st = GeometryKit3D.softRaspberryMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDoxLeaves(on root: SCNNode) {
        if root.childNode(withName: "htDoxLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDoxLeaves"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let l = GeometryKit3D.softRaspberryMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addDoxBees(on root: SCNNode) {
        if root.childNode(withName: "htDoxBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDoxBees"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let b = GeometryKit3D.softRaspberryMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDoxDew(on root: SCNNode) {
        if root.childNode(withName: "htDoxDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDoxDew"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<4 {
            let d = GeometryKit3D.softRaspberryMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addDoxGrass(on root: SCNNode) {
        if root.childNode(withName: "htDoxGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDoxGrass"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let g = GeometryKit3D.softRaspberryMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addDoxButterfly(on root: SCNNode) {
        if root.childNode(withName: "htDoxButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDoxButterfly"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<2 {
            let b = GeometryKit3D.softRaspberryMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDoxStone(on root: SCNNode) {
        if root.childNode(withName: "htDoxStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDoxStone"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let st = GeometryKit3D.softRaspberryMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDoxSoil(on root: SCNNode) {
        if root.childNode(withName: "htDoxSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDoxSoil"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softRaspberryMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDoxCloth(on root: SCNNode) {
        if root.childNode(withName: "htDoxCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDoxCloth"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softRaspberryMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDoxBase(on root: SCNNode) {
        if root.childNode(withName: "htDoxBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDoxBase"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softRaspberryMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDoxShadow(on root: SCNNode) {
        if root.childNode(withName: "htDoxShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDoxShadow"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softRaspberryMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftRaspberryMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
