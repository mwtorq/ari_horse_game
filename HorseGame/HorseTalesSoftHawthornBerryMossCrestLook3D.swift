import SceneKit
import UIKit

/// Soft HT SoftHawthornBerryMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftHawthornBerryMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addLlwBlooms(on: root)
        addLlwStems(on: root)
        addLlwLeaves(on: root)
        addLlwBees(on: root)
        addLlwDew(on: root)
        addLlwGrass(on: root)
        addLlwButterfly(on: root)
        addLlwStone(on: root)
        addLlwSoil(on: root)
        addLlwCloth(on: root)
        addLlwBase(on: root)
        addLlwShadow(on: root)
        polishSoftHawthornBerryMossCrestMaterials(on: root)
    }

    private static func addLlwBlooms(on root: SCNNode) {
        if root.childNode(withName: "htLlwBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLlwBlooms"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let b = GeometryKit3D.softHawthornBerryMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addLlwStems(on root: SCNNode) {
        if root.childNode(withName: "htLlwStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLlwStems"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let st = GeometryKit3D.softHawthornBerryMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addLlwLeaves(on root: SCNNode) {
        if root.childNode(withName: "htLlwLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLlwLeaves"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let l = GeometryKit3D.softHawthornBerryMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addLlwBees(on root: SCNNode) {
        if root.childNode(withName: "htLlwBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLlwBees"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let b = GeometryKit3D.softHawthornBerryMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addLlwDew(on root: SCNNode) {
        if root.childNode(withName: "htLlwDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLlwDew"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<4 {
            let d = GeometryKit3D.softHawthornBerryMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addLlwGrass(on root: SCNNode) {
        if root.childNode(withName: "htLlwGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLlwGrass"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let g = GeometryKit3D.softHawthornBerryMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addLlwButterfly(on root: SCNNode) {
        if root.childNode(withName: "htLlwButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLlwButterfly"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<2 {
            let b = GeometryKit3D.softHawthornBerryMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addLlwStone(on root: SCNNode) {
        if root.childNode(withName: "htLlwStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLlwStone"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let st = GeometryKit3D.softHawthornBerryMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addLlwSoil(on root: SCNNode) {
        if root.childNode(withName: "htLlwSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLlwSoil"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softHawthornBerryMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addLlwCloth(on root: SCNNode) {
        if root.childNode(withName: "htLlwCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLlwCloth"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softHawthornBerryMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addLlwBase(on root: SCNNode) {
        if root.childNode(withName: "htLlwBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLlwBase"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softHawthornBerryMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addLlwShadow(on root: SCNNode) {
        if root.childNode(withName: "htLlwShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLlwShadow"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softHawthornBerryMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftHawthornBerryMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
