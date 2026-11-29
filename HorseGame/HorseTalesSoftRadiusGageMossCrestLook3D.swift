import SceneKit
import UIKit

/// Soft HT SoftRadiusGageMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftRadiusGageMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addEGFBlooms(on: root)
        addEGFStems(on: root)
        addEGFLeaves(on: root)
        addEGFBees(on: root)
        addEGFDew(on: root)
        addEGFGrass(on: root)
        addEGFButterfly(on: root)
        addEGFStone(on: root)
        addEGFSoil(on: root)
        addEGFCloth(on: root)
        addEGFBase(on: root)
        addEGFShadow(on: root)
        polishSoftRadiusGageMossCrestMaterials(on: root)
    }

    private static func addEGFBlooms(on root: SCNNode) {
        if root.childNode(withName: "htEGFBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEGFBlooms"
        let p = WorldCoords3D.place(.house)
        for i in 0..<8 {
            let b = GeometryKit3D.softRadiusGageMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEGFStems(on root: SCNNode) {
        if root.childNode(withName: "htEGFStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEGFStems"
        let p = WorldCoords3D.place(.house)
        for i in 0..<8 {
            let st = GeometryKit3D.softRadiusGageMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEGFLeaves(on root: SCNNode) {
        if root.childNode(withName: "htEGFLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEGFLeaves"
        let p = WorldCoords3D.place(.house)
        for i in 0..<5 {
            let l = GeometryKit3D.softRadiusGageMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addEGFBees(on root: SCNNode) {
        if root.childNode(withName: "htEGFBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEGFBees"
        let p = WorldCoords3D.place(.house)
        for i in 0..<3 {
            let b = GeometryKit3D.softRadiusGageMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEGFDew(on root: SCNNode) {
        if root.childNode(withName: "htEGFDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEGFDew"
        let p = WorldCoords3D.place(.house)
        for i in 0..<4 {
            let d = GeometryKit3D.softRadiusGageMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addEGFGrass(on root: SCNNode) {
        if root.childNode(withName: "htEGFGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEGFGrass"
        let p = WorldCoords3D.place(.house)
        for i in 0..<5 {
            let g = GeometryKit3D.softRadiusGageMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addEGFButterfly(on root: SCNNode) {
        if root.childNode(withName: "htEGFButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEGFButterfly"
        let p = WorldCoords3D.place(.house)
        for i in 0..<2 {
            let b = GeometryKit3D.softRadiusGageMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEGFStone(on root: SCNNode) {
        if root.childNode(withName: "htEGFStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEGFStone"
        let p = WorldCoords3D.place(.house)
        for i in 0..<3 {
            let st = GeometryKit3D.softRadiusGageMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEGFSoil(on root: SCNNode) {
        if root.childNode(withName: "htEGFSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEGFSoil"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softRadiusGageMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEGFCloth(on root: SCNNode) {
        if root.childNode(withName: "htEGFCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEGFCloth"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softRadiusGageMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEGFBase(on root: SCNNode) {
        if root.childNode(withName: "htEGFBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEGFBase"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softRadiusGageMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEGFShadow(on root: SCNNode) {
        if root.childNode(withName: "htEGFShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEGFShadow"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softRadiusGageMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftRadiusGageMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
