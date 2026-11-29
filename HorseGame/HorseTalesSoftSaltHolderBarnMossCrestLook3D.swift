import SceneKit
import UIKit

/// Soft HT SoftSaltHolderBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftSaltHolderBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addFYMBlooms(on: root)
        addFYMStems(on: root)
        addFYMLeaves(on: root)
        addFYMBees(on: root)
        addFYMDew(on: root)
        addFYMGrass(on: root)
        addFYMButterfly(on: root)
        addFYMStone(on: root)
        addFYMSoil(on: root)
        addFYMCloth(on: root)
        addFYMBase(on: root)
        addFYMShadow(on: root)
        polishSoftSaltHolderBarnMossCrestMaterials(on: root)
    }

    private static func addFYMBlooms(on root: SCNNode) {
        if root.childNode(withName: "htFYMBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFYMBlooms"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let b = GeometryKit3D.softSaltHolderBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFYMStems(on root: SCNNode) {
        if root.childNode(withName: "htFYMStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFYMStems"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let st = GeometryKit3D.softSaltHolderBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFYMLeaves(on root: SCNNode) {
        if root.childNode(withName: "htFYMLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFYMLeaves"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let l = GeometryKit3D.softSaltHolderBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addFYMBees(on root: SCNNode) {
        if root.childNode(withName: "htFYMBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFYMBees"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let b = GeometryKit3D.softSaltHolderBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFYMDew(on root: SCNNode) {
        if root.childNode(withName: "htFYMDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFYMDew"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<4 {
            let d = GeometryKit3D.softSaltHolderBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addFYMGrass(on root: SCNNode) {
        if root.childNode(withName: "htFYMGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFYMGrass"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let g = GeometryKit3D.softSaltHolderBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addFYMButterfly(on root: SCNNode) {
        if root.childNode(withName: "htFYMButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFYMButterfly"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<2 {
            let b = GeometryKit3D.softSaltHolderBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFYMStone(on root: SCNNode) {
        if root.childNode(withName: "htFYMStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFYMStone"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let st = GeometryKit3D.softSaltHolderBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFYMSoil(on root: SCNNode) {
        if root.childNode(withName: "htFYMSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFYMSoil"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softSaltHolderBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFYMCloth(on root: SCNNode) {
        if root.childNode(withName: "htFYMCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFYMCloth"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softSaltHolderBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFYMBase(on root: SCNNode) {
        if root.childNode(withName: "htFYMBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFYMBase"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softSaltHolderBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFYMShadow(on root: SCNNode) {
        if root.childNode(withName: "htFYMShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFYMShadow"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softSaltHolderBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftSaltHolderBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
