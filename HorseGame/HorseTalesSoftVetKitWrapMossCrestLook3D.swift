import SceneKit
import UIKit

/// Soft HT SoftVetKitWrapMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftVetKitWrapMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addHLMBlooms(on: root)
        addHLMStems(on: root)
        addHLMLeaves(on: root)
        addHLMBees(on: root)
        addHLMDew(on: root)
        addHLMGrass(on: root)
        addHLMButterfly(on: root)
        addHLMStone(on: root)
        addHLMSoil(on: root)
        addHLMCloth(on: root)
        addHLMBase(on: root)
        addHLMShadow(on: root)
        polishSoftVetKitWrapMossCrestMaterials(on: root)
    }

    private static func addHLMBlooms(on root: SCNNode) {
        if root.childNode(withName: "htHLMBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHLMBlooms"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let b = GeometryKit3D.softVetKitWrapMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHLMStems(on root: SCNNode) {
        if root.childNode(withName: "htHLMStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHLMStems"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let st = GeometryKit3D.softVetKitWrapMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHLMLeaves(on root: SCNNode) {
        if root.childNode(withName: "htHLMLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHLMLeaves"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let l = GeometryKit3D.softVetKitWrapMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addHLMBees(on root: SCNNode) {
        if root.childNode(withName: "htHLMBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHLMBees"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let b = GeometryKit3D.softVetKitWrapMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHLMDew(on root: SCNNode) {
        if root.childNode(withName: "htHLMDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHLMDew"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<4 {
            let d = GeometryKit3D.softVetKitWrapMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addHLMGrass(on root: SCNNode) {
        if root.childNode(withName: "htHLMGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHLMGrass"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let g = GeometryKit3D.softVetKitWrapMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addHLMButterfly(on root: SCNNode) {
        if root.childNode(withName: "htHLMButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHLMButterfly"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<2 {
            let b = GeometryKit3D.softVetKitWrapMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHLMStone(on root: SCNNode) {
        if root.childNode(withName: "htHLMStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHLMStone"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let st = GeometryKit3D.softVetKitWrapMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHLMSoil(on root: SCNNode) {
        if root.childNode(withName: "htHLMSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHLMSoil"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softVetKitWrapMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHLMCloth(on root: SCNNode) {
        if root.childNode(withName: "htHLMCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHLMCloth"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softVetKitWrapMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHLMBase(on root: SCNNode) {
        if root.childNode(withName: "htHLMBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHLMBase"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softVetKitWrapMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHLMShadow(on root: SCNNode) {
        if root.childNode(withName: "htHLMShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHLMShadow"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softVetKitWrapMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftVetKitWrapMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
