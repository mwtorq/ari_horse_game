import SceneKit
import UIKit

/// Soft HT SoftCupLidBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftCupLidBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addJDFBlooms(on: root)
        addJDFStems(on: root)
        addJDFLeaves(on: root)
        addJDFBees(on: root)
        addJDFDew(on: root)
        addJDFGrass(on: root)
        addJDFButterfly(on: root)
        addJDFStone(on: root)
        addJDFSoil(on: root)
        addJDFCloth(on: root)
        addJDFBase(on: root)
        addJDFShadow(on: root)
        polishSoftCupLidBarnMossCrestMaterials(on: root)
    }

    private static func addJDFBlooms(on root: SCNNode) {
        if root.childNode(withName: "htJDFBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJDFBlooms"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let b = GeometryKit3D.softCupLidBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJDFStems(on root: SCNNode) {
        if root.childNode(withName: "htJDFStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJDFStems"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let st = GeometryKit3D.softCupLidBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJDFLeaves(on root: SCNNode) {
        if root.childNode(withName: "htJDFLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJDFLeaves"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let l = GeometryKit3D.softCupLidBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addJDFBees(on root: SCNNode) {
        if root.childNode(withName: "htJDFBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJDFBees"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let b = GeometryKit3D.softCupLidBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJDFDew(on root: SCNNode) {
        if root.childNode(withName: "htJDFDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJDFDew"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<4 {
            let d = GeometryKit3D.softCupLidBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addJDFGrass(on root: SCNNode) {
        if root.childNode(withName: "htJDFGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJDFGrass"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let g = GeometryKit3D.softCupLidBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addJDFButterfly(on root: SCNNode) {
        if root.childNode(withName: "htJDFButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJDFButterfly"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<2 {
            let b = GeometryKit3D.softCupLidBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJDFStone(on root: SCNNode) {
        if root.childNode(withName: "htJDFStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJDFStone"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let st = GeometryKit3D.softCupLidBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJDFSoil(on root: SCNNode) {
        if root.childNode(withName: "htJDFSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJDFSoil"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softCupLidBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJDFCloth(on root: SCNNode) {
        if root.childNode(withName: "htJDFCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJDFCloth"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softCupLidBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJDFBase(on root: SCNNode) {
        if root.childNode(withName: "htJDFBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJDFBase"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softCupLidBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJDFShadow(on root: SCNNode) {
        if root.childNode(withName: "htJDFShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJDFShadow"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softCupLidBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftCupLidBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
