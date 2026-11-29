import SceneKit
import UIKit

/// Soft HT SoftShoeStampMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftShoeStampMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addCFBBlooms(on: root)
        addCFBStems(on: root)
        addCFBLeaves(on: root)
        addCFBBees(on: root)
        addCFBDew(on: root)
        addCFBGrass(on: root)
        addCFBButterfly(on: root)
        addCFBStone(on: root)
        addCFBSoil(on: root)
        addCFBCloth(on: root)
        addCFBBase(on: root)
        addCFBShadow(on: root)
        polishSoftShoeStampMossCrestMaterials(on: root)
    }

    private static func addCFBBlooms(on root: SCNNode) {
        if root.childNode(withName: "htCFBBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCFBBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softShoeStampMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCFBStems(on root: SCNNode) {
        if root.childNode(withName: "htCFBStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCFBStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softShoeStampMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCFBLeaves(on root: SCNNode) {
        if root.childNode(withName: "htCFBLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCFBLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softShoeStampMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addCFBBees(on root: SCNNode) {
        if root.childNode(withName: "htCFBBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCFBBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softShoeStampMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCFBDew(on root: SCNNode) {
        if root.childNode(withName: "htCFBDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCFBDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softShoeStampMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addCFBGrass(on root: SCNNode) {
        if root.childNode(withName: "htCFBGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCFBGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softShoeStampMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addCFBButterfly(on root: SCNNode) {
        if root.childNode(withName: "htCFBButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCFBButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softShoeStampMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCFBStone(on root: SCNNode) {
        if root.childNode(withName: "htCFBStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCFBStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softShoeStampMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCFBSoil(on root: SCNNode) {
        if root.childNode(withName: "htCFBSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCFBSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softShoeStampMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCFBCloth(on root: SCNNode) {
        if root.childNode(withName: "htCFBCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCFBCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softShoeStampMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCFBBase(on root: SCNNode) {
        if root.childNode(withName: "htCFBBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCFBBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softShoeStampMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCFBShadow(on root: SCNNode) {
        if root.childNode(withName: "htCFBShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCFBShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softShoeStampMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftShoeStampMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
