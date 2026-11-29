import SceneKit
import UIKit

/// Soft HT SoftExitLaneMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftExitLaneMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addBAFBlooms(on: root)
        addBAFStems(on: root)
        addBAFLeaves(on: root)
        addBAFBees(on: root)
        addBAFDew(on: root)
        addBAFGrass(on: root)
        addBAFButterfly(on: root)
        addBAFStone(on: root)
        addBAFSoil(on: root)
        addBAFCloth(on: root)
        addBAFBase(on: root)
        addBAFShadow(on: root)
        polishSoftExitLaneMossCrestMaterials(on: root)
    }

    private static func addBAFBlooms(on root: SCNNode) {
        if root.childNode(withName: "htBAFBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBAFBlooms"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let b = GeometryKit3D.softExitLaneMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBAFStems(on root: SCNNode) {
        if root.childNode(withName: "htBAFStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBAFStems"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let st = GeometryKit3D.softExitLaneMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBAFLeaves(on root: SCNNode) {
        if root.childNode(withName: "htBAFLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBAFLeaves"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let l = GeometryKit3D.softExitLaneMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addBAFBees(on root: SCNNode) {
        if root.childNode(withName: "htBAFBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBAFBees"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let b = GeometryKit3D.softExitLaneMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBAFDew(on root: SCNNode) {
        if root.childNode(withName: "htBAFDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBAFDew"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<4 {
            let d = GeometryKit3D.softExitLaneMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addBAFGrass(on root: SCNNode) {
        if root.childNode(withName: "htBAFGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBAFGrass"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let g = GeometryKit3D.softExitLaneMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addBAFButterfly(on root: SCNNode) {
        if root.childNode(withName: "htBAFButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBAFButterfly"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<2 {
            let b = GeometryKit3D.softExitLaneMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBAFStone(on root: SCNNode) {
        if root.childNode(withName: "htBAFStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBAFStone"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let st = GeometryKit3D.softExitLaneMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBAFSoil(on root: SCNNode) {
        if root.childNode(withName: "htBAFSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBAFSoil"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softExitLaneMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBAFCloth(on root: SCNNode) {
        if root.childNode(withName: "htBAFCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBAFCloth"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softExitLaneMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBAFBase(on root: SCNNode) {
        if root.childNode(withName: "htBAFBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBAFBase"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softExitLaneMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBAFShadow(on root: SCNNode) {
        if root.childNode(withName: "htBAFShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBAFShadow"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softExitLaneMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftExitLaneMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
