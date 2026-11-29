import SceneKit
import UIKit

/// Soft HT SoftAcepromazinePasteMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftAcepromazinePasteMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addFEFBlooms(on: root)
        addFEFStems(on: root)
        addFEFLeaves(on: root)
        addFEFBees(on: root)
        addFEFDew(on: root)
        addFEFGrass(on: root)
        addFEFButterfly(on: root)
        addFEFStone(on: root)
        addFEFSoil(on: root)
        addFEFCloth(on: root)
        addFEFBase(on: root)
        addFEFShadow(on: root)
        polishSoftAcepromazinePasteMossCrestMaterials(on: root)
    }

    private static func addFEFBlooms(on root: SCNNode) {
        if root.childNode(withName: "htFEFBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFEFBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softAcepromazinePasteMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFEFStems(on root: SCNNode) {
        if root.childNode(withName: "htFEFStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFEFStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softAcepromazinePasteMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFEFLeaves(on root: SCNNode) {
        if root.childNode(withName: "htFEFLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFEFLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softAcepromazinePasteMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addFEFBees(on root: SCNNode) {
        if root.childNode(withName: "htFEFBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFEFBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softAcepromazinePasteMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFEFDew(on root: SCNNode) {
        if root.childNode(withName: "htFEFDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFEFDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softAcepromazinePasteMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addFEFGrass(on root: SCNNode) {
        if root.childNode(withName: "htFEFGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFEFGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softAcepromazinePasteMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addFEFButterfly(on root: SCNNode) {
        if root.childNode(withName: "htFEFButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFEFButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softAcepromazinePasteMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFEFStone(on root: SCNNode) {
        if root.childNode(withName: "htFEFStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFEFStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softAcepromazinePasteMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFEFSoil(on root: SCNNode) {
        if root.childNode(withName: "htFEFSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFEFSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softAcepromazinePasteMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFEFCloth(on root: SCNNode) {
        if root.childNode(withName: "htFEFCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFEFCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softAcepromazinePasteMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFEFBase(on root: SCNNode) {
        if root.childNode(withName: "htFEFBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFEFBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softAcepromazinePasteMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFEFShadow(on root: SCNNode) {
        if root.childNode(withName: "htFEFShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFEFShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softAcepromazinePasteMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftAcepromazinePasteMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
