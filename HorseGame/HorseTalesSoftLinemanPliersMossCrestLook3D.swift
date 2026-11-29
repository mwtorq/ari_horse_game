import SceneKit
import UIKit

/// Soft HT SoftLinemanPliersMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftLinemanPliersMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addCWOBlooms(on: root)
        addCWOStems(on: root)
        addCWOLeaves(on: root)
        addCWOBees(on: root)
        addCWODew(on: root)
        addCWOGrass(on: root)
        addCWOButterfly(on: root)
        addCWOStone(on: root)
        addCWOSoil(on: root)
        addCWOCloth(on: root)
        addCWOBase(on: root)
        addCWOShadow(on: root)
        polishSoftLinemanPliersMossCrestMaterials(on: root)
    }

    private static func addCWOBlooms(on root: SCNNode) {
        if root.childNode(withName: "htCWOBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCWOBlooms"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let b = GeometryKit3D.softLinemanPliersMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCWOStems(on root: SCNNode) {
        if root.childNode(withName: "htCWOStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCWOStems"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let st = GeometryKit3D.softLinemanPliersMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCWOLeaves(on root: SCNNode) {
        if root.childNode(withName: "htCWOLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCWOLeaves"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let l = GeometryKit3D.softLinemanPliersMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addCWOBees(on root: SCNNode) {
        if root.childNode(withName: "htCWOBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCWOBees"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let b = GeometryKit3D.softLinemanPliersMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCWODew(on root: SCNNode) {
        if root.childNode(withName: "htCWODew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCWODew"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<4 {
            let d = GeometryKit3D.softLinemanPliersMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addCWOGrass(on root: SCNNode) {
        if root.childNode(withName: "htCWOGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCWOGrass"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let g = GeometryKit3D.softLinemanPliersMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addCWOButterfly(on root: SCNNode) {
        if root.childNode(withName: "htCWOButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCWOButterfly"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<2 {
            let b = GeometryKit3D.softLinemanPliersMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCWOStone(on root: SCNNode) {
        if root.childNode(withName: "htCWOStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCWOStone"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let st = GeometryKit3D.softLinemanPliersMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCWOSoil(on root: SCNNode) {
        if root.childNode(withName: "htCWOSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCWOSoil"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softLinemanPliersMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCWOCloth(on root: SCNNode) {
        if root.childNode(withName: "htCWOCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCWOCloth"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softLinemanPliersMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCWOBase(on root: SCNNode) {
        if root.childNode(withName: "htCWOBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCWOBase"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softLinemanPliersMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCWOShadow(on root: SCNNode) {
        if root.childNode(withName: "htCWOShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCWOShadow"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softLinemanPliersMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftLinemanPliersMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
