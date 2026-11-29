import SceneKit
import UIKit

/// Soft HT SoftIoMothMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftIoMothMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addHvmBlooms(on: root)
        addHvmStems(on: root)
        addHvmLeaves(on: root)
        addHvmBees(on: root)
        addHvmDew(on: root)
        addHvmGrass(on: root)
        addHvmButterfly(on: root)
        addHvmStone(on: root)
        addHvmSoil(on: root)
        addHvmCloth(on: root)
        addHvmBase(on: root)
        addHvmShadow(on: root)
        polishSoftIoMothMossCrestMaterials(on: root)
    }

    private static func addHvmBlooms(on root: SCNNode) {
        if root.childNode(withName: "htHvmBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHvmBlooms"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let b = GeometryKit3D.softIoMothMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHvmStems(on root: SCNNode) {
        if root.childNode(withName: "htHvmStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHvmStems"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let st = GeometryKit3D.softIoMothMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHvmLeaves(on root: SCNNode) {
        if root.childNode(withName: "htHvmLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHvmLeaves"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let l = GeometryKit3D.softIoMothMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addHvmBees(on root: SCNNode) {
        if root.childNode(withName: "htHvmBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHvmBees"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let b = GeometryKit3D.softIoMothMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHvmDew(on root: SCNNode) {
        if root.childNode(withName: "htHvmDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHvmDew"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<4 {
            let d = GeometryKit3D.softIoMothMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addHvmGrass(on root: SCNNode) {
        if root.childNode(withName: "htHvmGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHvmGrass"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let g = GeometryKit3D.softIoMothMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addHvmButterfly(on root: SCNNode) {
        if root.childNode(withName: "htHvmButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHvmButterfly"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<2 {
            let b = GeometryKit3D.softIoMothMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHvmStone(on root: SCNNode) {
        if root.childNode(withName: "htHvmStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHvmStone"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let st = GeometryKit3D.softIoMothMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHvmSoil(on root: SCNNode) {
        if root.childNode(withName: "htHvmSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHvmSoil"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softIoMothMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHvmCloth(on root: SCNNode) {
        if root.childNode(withName: "htHvmCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHvmCloth"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softIoMothMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHvmBase(on root: SCNNode) {
        if root.childNode(withName: "htHvmBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHvmBase"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softIoMothMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHvmShadow(on root: SCNNode) {
        if root.childNode(withName: "htHvmShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHvmShadow"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softIoMothMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftIoMothMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
