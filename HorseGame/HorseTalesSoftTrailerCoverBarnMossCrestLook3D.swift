import SceneKit
import UIKit

/// Soft HT SoftTrailerCoverBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftTrailerCoverBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addFVFBlooms(on: root)
        addFVFStems(on: root)
        addFVFLeaves(on: root)
        addFVFBees(on: root)
        addFVFDew(on: root)
        addFVFGrass(on: root)
        addFVFButterfly(on: root)
        addFVFStone(on: root)
        addFVFSoil(on: root)
        addFVFCloth(on: root)
        addFVFBase(on: root)
        addFVFShadow(on: root)
        polishSoftTrailerCoverBarnMossCrestMaterials(on: root)
    }

    private static func addFVFBlooms(on root: SCNNode) {
        if root.childNode(withName: "htFVFBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFVFBlooms"
        let p = WorldCoords3D.place(.house)
        for i in 0..<8 {
            let b = GeometryKit3D.softTrailerCoverBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFVFStems(on root: SCNNode) {
        if root.childNode(withName: "htFVFStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFVFStems"
        let p = WorldCoords3D.place(.house)
        for i in 0..<8 {
            let st = GeometryKit3D.softTrailerCoverBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFVFLeaves(on root: SCNNode) {
        if root.childNode(withName: "htFVFLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFVFLeaves"
        let p = WorldCoords3D.place(.house)
        for i in 0..<5 {
            let l = GeometryKit3D.softTrailerCoverBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addFVFBees(on root: SCNNode) {
        if root.childNode(withName: "htFVFBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFVFBees"
        let p = WorldCoords3D.place(.house)
        for i in 0..<3 {
            let b = GeometryKit3D.softTrailerCoverBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFVFDew(on root: SCNNode) {
        if root.childNode(withName: "htFVFDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFVFDew"
        let p = WorldCoords3D.place(.house)
        for i in 0..<4 {
            let d = GeometryKit3D.softTrailerCoverBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addFVFGrass(on root: SCNNode) {
        if root.childNode(withName: "htFVFGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFVFGrass"
        let p = WorldCoords3D.place(.house)
        for i in 0..<5 {
            let g = GeometryKit3D.softTrailerCoverBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addFVFButterfly(on root: SCNNode) {
        if root.childNode(withName: "htFVFButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFVFButterfly"
        let p = WorldCoords3D.place(.house)
        for i in 0..<2 {
            let b = GeometryKit3D.softTrailerCoverBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFVFStone(on root: SCNNode) {
        if root.childNode(withName: "htFVFStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFVFStone"
        let p = WorldCoords3D.place(.house)
        for i in 0..<3 {
            let st = GeometryKit3D.softTrailerCoverBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFVFSoil(on root: SCNNode) {
        if root.childNode(withName: "htFVFSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFVFSoil"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softTrailerCoverBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFVFCloth(on root: SCNNode) {
        if root.childNode(withName: "htFVFCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFVFCloth"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softTrailerCoverBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFVFBase(on root: SCNNode) {
        if root.childNode(withName: "htFVFBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFVFBase"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softTrailerCoverBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFVFShadow(on root: SCNNode) {
        if root.childNode(withName: "htFVFShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFVFShadow"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softTrailerCoverBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftTrailerCoverBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
