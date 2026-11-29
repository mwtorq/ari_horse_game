import SceneKit
import UIKit

/// Soft HT SoftThymeRowMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftThymeRowMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addAHFBlooms(on: root)
        addAHFStems(on: root)
        addAHFLeaves(on: root)
        addAHFBees(on: root)
        addAHFDew(on: root)
        addAHFGrass(on: root)
        addAHFButterfly(on: root)
        addAHFStone(on: root)
        addAHFSoil(on: root)
        addAHFCloth(on: root)
        addAHFBase(on: root)
        addAHFShadow(on: root)
        polishSoftThymeRowMossCrestMaterials(on: root)
    }

    private static func addAHFBlooms(on root: SCNNode) {
        if root.childNode(withName: "htAHFBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAHFBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softThymeRowMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAHFStems(on root: SCNNode) {
        if root.childNode(withName: "htAHFStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAHFStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softThymeRowMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addAHFLeaves(on root: SCNNode) {
        if root.childNode(withName: "htAHFLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAHFLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softThymeRowMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addAHFBees(on root: SCNNode) {
        if root.childNode(withName: "htAHFBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAHFBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softThymeRowMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAHFDew(on root: SCNNode) {
        if root.childNode(withName: "htAHFDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAHFDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softThymeRowMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addAHFGrass(on root: SCNNode) {
        if root.childNode(withName: "htAHFGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAHFGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softThymeRowMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addAHFButterfly(on root: SCNNode) {
        if root.childNode(withName: "htAHFButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAHFButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softThymeRowMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAHFStone(on root: SCNNode) {
        if root.childNode(withName: "htAHFStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAHFStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softThymeRowMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addAHFSoil(on root: SCNNode) {
        if root.childNode(withName: "htAHFSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAHFSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softThymeRowMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAHFCloth(on root: SCNNode) {
        if root.childNode(withName: "htAHFCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAHFCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softThymeRowMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAHFBase(on root: SCNNode) {
        if root.childNode(withName: "htAHFBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAHFBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softThymeRowMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAHFShadow(on root: SCNNode) {
        if root.childNode(withName: "htAHFShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAHFShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softThymeRowMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftThymeRowMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
