import SceneKit
import UIKit

/// Soft HT SoftHameStrapMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftHameStrapMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addBXQBlooms(on: root)
        addBXQStems(on: root)
        addBXQLeaves(on: root)
        addBXQBees(on: root)
        addBXQDew(on: root)
        addBXQGrass(on: root)
        addBXQButterfly(on: root)
        addBXQStone(on: root)
        addBXQSoil(on: root)
        addBXQCloth(on: root)
        addBXQBase(on: root)
        addBXQShadow(on: root)
        polishSoftHameStrapMossCrestMaterials(on: root)
    }

    private static func addBXQBlooms(on root: SCNNode) {
        if root.childNode(withName: "htBXQBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBXQBlooms"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let b = GeometryKit3D.softHameStrapMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBXQStems(on root: SCNNode) {
        if root.childNode(withName: "htBXQStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBXQStems"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let st = GeometryKit3D.softHameStrapMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBXQLeaves(on root: SCNNode) {
        if root.childNode(withName: "htBXQLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBXQLeaves"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let l = GeometryKit3D.softHameStrapMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addBXQBees(on root: SCNNode) {
        if root.childNode(withName: "htBXQBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBXQBees"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let b = GeometryKit3D.softHameStrapMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBXQDew(on root: SCNNode) {
        if root.childNode(withName: "htBXQDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBXQDew"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<4 {
            let d = GeometryKit3D.softHameStrapMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addBXQGrass(on root: SCNNode) {
        if root.childNode(withName: "htBXQGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBXQGrass"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let g = GeometryKit3D.softHameStrapMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addBXQButterfly(on root: SCNNode) {
        if root.childNode(withName: "htBXQButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBXQButterfly"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<2 {
            let b = GeometryKit3D.softHameStrapMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBXQStone(on root: SCNNode) {
        if root.childNode(withName: "htBXQStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBXQStone"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let st = GeometryKit3D.softHameStrapMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBXQSoil(on root: SCNNode) {
        if root.childNode(withName: "htBXQSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBXQSoil"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softHameStrapMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBXQCloth(on root: SCNNode) {
        if root.childNode(withName: "htBXQCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBXQCloth"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softHameStrapMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBXQBase(on root: SCNNode) {
        if root.childNode(withName: "htBXQBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBXQBase"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softHameStrapMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBXQShadow(on root: SCNNode) {
        if root.childNode(withName: "htBXQShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBXQShadow"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softHameStrapMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftHameStrapMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
