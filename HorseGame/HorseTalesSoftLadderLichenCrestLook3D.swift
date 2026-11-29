import SceneKit
import UIKit

/// Soft HT SoftLadderLichenCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftLadderLichenCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addPsiBlooms(on: root)
        addPsiStems(on: root)
        addPsiLeaves(on: root)
        addPsiBees(on: root)
        addPsiDew(on: root)
        addPsiGrass(on: root)
        addPsiButterfly(on: root)
        addPsiStone(on: root)
        addPsiSoil(on: root)
        addPsiCloth(on: root)
        addPsiBase(on: root)
        addPsiShadow(on: root)
        polishSoftLadderLichenCrestMaterials(on: root)
    }

    private static func addPsiBlooms(on root: SCNNode) {
        if root.childNode(withName: "htPsiBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPsiBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softLadderLichenCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addPsiStems(on root: SCNNode) {
        if root.childNode(withName: "htPsiStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPsiStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softLadderLichenCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addPsiLeaves(on root: SCNNode) {
        if root.childNode(withName: "htPsiLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPsiLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softLadderLichenCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addPsiBees(on root: SCNNode) {
        if root.childNode(withName: "htPsiBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPsiBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softLadderLichenCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addPsiDew(on root: SCNNode) {
        if root.childNode(withName: "htPsiDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPsiDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softLadderLichenCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addPsiGrass(on root: SCNNode) {
        if root.childNode(withName: "htPsiGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPsiGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softLadderLichenCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addPsiButterfly(on root: SCNNode) {
        if root.childNode(withName: "htPsiButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPsiButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softLadderLichenCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addPsiStone(on root: SCNNode) {
        if root.childNode(withName: "htPsiStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPsiStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softLadderLichenCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addPsiSoil(on root: SCNNode) {
        if root.childNode(withName: "htPsiSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPsiSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softLadderLichenCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addPsiCloth(on root: SCNNode) {
        if root.childNode(withName: "htPsiCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPsiCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softLadderLichenCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addPsiBase(on root: SCNNode) {
        if root.childNode(withName: "htPsiBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPsiBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softLadderLichenCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addPsiShadow(on root: SCNNode) {
        if root.childNode(withName: "htPsiShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPsiShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softLadderLichenCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftLadderLichenCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
