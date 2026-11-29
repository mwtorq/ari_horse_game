import SceneKit
import UIKit

/// Soft HT SoftChapsHalfBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftChapsHalfBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addIGFBlooms(on: root)
        addIGFStems(on: root)
        addIGFLeaves(on: root)
        addIGFBees(on: root)
        addIGFDew(on: root)
        addIGFGrass(on: root)
        addIGFButterfly(on: root)
        addIGFStone(on: root)
        addIGFSoil(on: root)
        addIGFCloth(on: root)
        addIGFBase(on: root)
        addIGFShadow(on: root)
        polishSoftChapsHalfBarnMossCrestMaterials(on: root)
    }

    private static func addIGFBlooms(on root: SCNNode) {
        if root.childNode(withName: "htIGFBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIGFBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softChapsHalfBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIGFStems(on root: SCNNode) {
        if root.childNode(withName: "htIGFStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIGFStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softChapsHalfBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIGFLeaves(on root: SCNNode) {
        if root.childNode(withName: "htIGFLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIGFLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softChapsHalfBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addIGFBees(on root: SCNNode) {
        if root.childNode(withName: "htIGFBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIGFBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softChapsHalfBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIGFDew(on root: SCNNode) {
        if root.childNode(withName: "htIGFDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIGFDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softChapsHalfBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addIGFGrass(on root: SCNNode) {
        if root.childNode(withName: "htIGFGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIGFGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softChapsHalfBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addIGFButterfly(on root: SCNNode) {
        if root.childNode(withName: "htIGFButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIGFButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softChapsHalfBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIGFStone(on root: SCNNode) {
        if root.childNode(withName: "htIGFStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIGFStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softChapsHalfBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIGFSoil(on root: SCNNode) {
        if root.childNode(withName: "htIGFSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIGFSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softChapsHalfBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIGFCloth(on root: SCNNode) {
        if root.childNode(withName: "htIGFCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIGFCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softChapsHalfBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIGFBase(on root: SCNNode) {
        if root.childNode(withName: "htIGFBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIGFBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softChapsHalfBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIGFShadow(on root: SCNNode) {
        if root.childNode(withName: "htIGFShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIGFShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softChapsHalfBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftChapsHalfBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
