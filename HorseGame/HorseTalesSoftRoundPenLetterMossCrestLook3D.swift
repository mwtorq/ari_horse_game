import SceneKit
import UIKit

/// Soft HT SoftRoundPenLetterMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftRoundPenLetterMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addHCFBlooms(on: root)
        addHCFStems(on: root)
        addHCFLeaves(on: root)
        addHCFBees(on: root)
        addHCFDew(on: root)
        addHCFGrass(on: root)
        addHCFButterfly(on: root)
        addHCFStone(on: root)
        addHCFSoil(on: root)
        addHCFCloth(on: root)
        addHCFBase(on: root)
        addHCFShadow(on: root)
        polishSoftRoundPenLetterMossCrestMaterials(on: root)
    }

    private static func addHCFBlooms(on root: SCNNode) {
        if root.childNode(withName: "htHCFBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHCFBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softRoundPenLetterMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHCFStems(on root: SCNNode) {
        if root.childNode(withName: "htHCFStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHCFStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softRoundPenLetterMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHCFLeaves(on root: SCNNode) {
        if root.childNode(withName: "htHCFLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHCFLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softRoundPenLetterMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addHCFBees(on root: SCNNode) {
        if root.childNode(withName: "htHCFBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHCFBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softRoundPenLetterMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHCFDew(on root: SCNNode) {
        if root.childNode(withName: "htHCFDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHCFDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softRoundPenLetterMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addHCFGrass(on root: SCNNode) {
        if root.childNode(withName: "htHCFGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHCFGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softRoundPenLetterMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addHCFButterfly(on root: SCNNode) {
        if root.childNode(withName: "htHCFButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHCFButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softRoundPenLetterMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHCFStone(on root: SCNNode) {
        if root.childNode(withName: "htHCFStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHCFStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softRoundPenLetterMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHCFSoil(on root: SCNNode) {
        if root.childNode(withName: "htHCFSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHCFSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softRoundPenLetterMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHCFCloth(on root: SCNNode) {
        if root.childNode(withName: "htHCFCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHCFCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softRoundPenLetterMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHCFBase(on root: SCNNode) {
        if root.childNode(withName: "htHCFBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHCFBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softRoundPenLetterMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHCFShadow(on root: SCNNode) {
        if root.childNode(withName: "htHCFShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHCFShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softRoundPenLetterMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftRoundPenLetterMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
