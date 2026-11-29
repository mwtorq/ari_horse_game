import SceneKit
import UIKit

/// Soft HT SoftPessoaSetMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftPessoaSetMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addBVMBlooms(on: root)
        addBVMStems(on: root)
        addBVMLeaves(on: root)
        addBVMBees(on: root)
        addBVMDew(on: root)
        addBVMGrass(on: root)
        addBVMButterfly(on: root)
        addBVMStone(on: root)
        addBVMSoil(on: root)
        addBVMCloth(on: root)
        addBVMBase(on: root)
        addBVMShadow(on: root)
        polishSoftPessoaSetMossCrestMaterials(on: root)
    }

    private static func addBVMBlooms(on root: SCNNode) {
        if root.childNode(withName: "htBVMBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBVMBlooms"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let b = GeometryKit3D.softPessoaSetMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBVMStems(on root: SCNNode) {
        if root.childNode(withName: "htBVMStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBVMStems"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let st = GeometryKit3D.softPessoaSetMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBVMLeaves(on root: SCNNode) {
        if root.childNode(withName: "htBVMLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBVMLeaves"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let l = GeometryKit3D.softPessoaSetMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addBVMBees(on root: SCNNode) {
        if root.childNode(withName: "htBVMBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBVMBees"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let b = GeometryKit3D.softPessoaSetMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBVMDew(on root: SCNNode) {
        if root.childNode(withName: "htBVMDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBVMDew"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<4 {
            let d = GeometryKit3D.softPessoaSetMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addBVMGrass(on root: SCNNode) {
        if root.childNode(withName: "htBVMGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBVMGrass"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let g = GeometryKit3D.softPessoaSetMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addBVMButterfly(on root: SCNNode) {
        if root.childNode(withName: "htBVMButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBVMButterfly"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<2 {
            let b = GeometryKit3D.softPessoaSetMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBVMStone(on root: SCNNode) {
        if root.childNode(withName: "htBVMStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBVMStone"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let st = GeometryKit3D.softPessoaSetMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBVMSoil(on root: SCNNode) {
        if root.childNode(withName: "htBVMSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBVMSoil"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softPessoaSetMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBVMCloth(on root: SCNNode) {
        if root.childNode(withName: "htBVMCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBVMCloth"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softPessoaSetMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBVMBase(on root: SCNNode) {
        if root.childNode(withName: "htBVMBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBVMBase"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softPessoaSetMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBVMShadow(on root: SCNNode) {
        if root.childNode(withName: "htBVMShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBVMShadow"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softPessoaSetMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftPessoaSetMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
