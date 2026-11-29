import SceneKit
import UIKit

/// Soft HT SoftPessoaRigBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftPessoaRigBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addFLVBlooms(on: root)
        addFLVStems(on: root)
        addFLVLeaves(on: root)
        addFLVBees(on: root)
        addFLVDew(on: root)
        addFLVGrass(on: root)
        addFLVButterfly(on: root)
        addFLVStone(on: root)
        addFLVSoil(on: root)
        addFLVCloth(on: root)
        addFLVBase(on: root)
        addFLVShadow(on: root)
        polishSoftPessoaRigBarnMossCrestMaterials(on: root)
    }

    private static func addFLVBlooms(on root: SCNNode) {
        if root.childNode(withName: "htFLVBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFLVBlooms"
        let p = WorldCoords3D.place(.house)
        for i in 0..<8 {
            let b = GeometryKit3D.softPessoaRigBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFLVStems(on root: SCNNode) {
        if root.childNode(withName: "htFLVStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFLVStems"
        let p = WorldCoords3D.place(.house)
        for i in 0..<8 {
            let st = GeometryKit3D.softPessoaRigBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFLVLeaves(on root: SCNNode) {
        if root.childNode(withName: "htFLVLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFLVLeaves"
        let p = WorldCoords3D.place(.house)
        for i in 0..<5 {
            let l = GeometryKit3D.softPessoaRigBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addFLVBees(on root: SCNNode) {
        if root.childNode(withName: "htFLVBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFLVBees"
        let p = WorldCoords3D.place(.house)
        for i in 0..<3 {
            let b = GeometryKit3D.softPessoaRigBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFLVDew(on root: SCNNode) {
        if root.childNode(withName: "htFLVDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFLVDew"
        let p = WorldCoords3D.place(.house)
        for i in 0..<4 {
            let d = GeometryKit3D.softPessoaRigBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addFLVGrass(on root: SCNNode) {
        if root.childNode(withName: "htFLVGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFLVGrass"
        let p = WorldCoords3D.place(.house)
        for i in 0..<5 {
            let g = GeometryKit3D.softPessoaRigBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addFLVButterfly(on root: SCNNode) {
        if root.childNode(withName: "htFLVButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFLVButterfly"
        let p = WorldCoords3D.place(.house)
        for i in 0..<2 {
            let b = GeometryKit3D.softPessoaRigBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFLVStone(on root: SCNNode) {
        if root.childNode(withName: "htFLVStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFLVStone"
        let p = WorldCoords3D.place(.house)
        for i in 0..<3 {
            let st = GeometryKit3D.softPessoaRigBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFLVSoil(on root: SCNNode) {
        if root.childNode(withName: "htFLVSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFLVSoil"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softPessoaRigBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFLVCloth(on root: SCNNode) {
        if root.childNode(withName: "htFLVCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFLVCloth"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softPessoaRigBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFLVBase(on root: SCNNode) {
        if root.childNode(withName: "htFLVBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFLVBase"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softPessoaRigBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFLVShadow(on root: SCNNode) {
        if root.childNode(withName: "htFLVShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFLVShadow"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softPessoaRigBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftPessoaRigBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
