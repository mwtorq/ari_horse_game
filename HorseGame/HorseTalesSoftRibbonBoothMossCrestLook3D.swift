import SceneKit
import UIKit

/// Soft HT SoftRibbonBoothMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftRibbonBoothMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addATFBlooms(on: root)
        addATFStems(on: root)
        addATFLeaves(on: root)
        addATFBees(on: root)
        addATFDew(on: root)
        addATFGrass(on: root)
        addATFButterfly(on: root)
        addATFStone(on: root)
        addATFSoil(on: root)
        addATFCloth(on: root)
        addATFBase(on: root)
        addATFShadow(on: root)
        polishSoftRibbonBoothMossCrestMaterials(on: root)
    }

    private static func addATFBlooms(on root: SCNNode) {
        if root.childNode(withName: "htATFBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htATFBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softRibbonBoothMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addATFStems(on root: SCNNode) {
        if root.childNode(withName: "htATFStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htATFStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softRibbonBoothMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addATFLeaves(on root: SCNNode) {
        if root.childNode(withName: "htATFLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htATFLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softRibbonBoothMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addATFBees(on root: SCNNode) {
        if root.childNode(withName: "htATFBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htATFBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softRibbonBoothMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addATFDew(on root: SCNNode) {
        if root.childNode(withName: "htATFDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htATFDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softRibbonBoothMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addATFGrass(on root: SCNNode) {
        if root.childNode(withName: "htATFGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htATFGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softRibbonBoothMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addATFButterfly(on root: SCNNode) {
        if root.childNode(withName: "htATFButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htATFButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softRibbonBoothMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addATFStone(on root: SCNNode) {
        if root.childNode(withName: "htATFStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htATFStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softRibbonBoothMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addATFSoil(on root: SCNNode) {
        if root.childNode(withName: "htATFSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htATFSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softRibbonBoothMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addATFCloth(on root: SCNNode) {
        if root.childNode(withName: "htATFCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htATFCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softRibbonBoothMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addATFBase(on root: SCNNode) {
        if root.childNode(withName: "htATFBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htATFBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softRibbonBoothMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addATFShadow(on root: SCNNode) {
        if root.childNode(withName: "htATFShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htATFShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softRibbonBoothMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftRibbonBoothMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
