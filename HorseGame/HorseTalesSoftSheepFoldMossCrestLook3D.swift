import SceneKit
import UIKit

/// Soft HT SoftSheepFoldMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftSheepFoldMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addASFBlooms(on: root)
        addASFStems(on: root)
        addASFLeaves(on: root)
        addASFBees(on: root)
        addASFDew(on: root)
        addASFGrass(on: root)
        addASFButterfly(on: root)
        addASFStone(on: root)
        addASFSoil(on: root)
        addASFCloth(on: root)
        addASFBase(on: root)
        addASFShadow(on: root)
        polishSoftSheepFoldMossCrestMaterials(on: root)
    }

    private static func addASFBlooms(on root: SCNNode) {
        if root.childNode(withName: "htASFBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htASFBlooms"
        let p = WorldCoords3D.place(.house)
        for i in 0..<8 {
            let b = GeometryKit3D.softSheepFoldMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addASFStems(on root: SCNNode) {
        if root.childNode(withName: "htASFStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htASFStems"
        let p = WorldCoords3D.place(.house)
        for i in 0..<8 {
            let st = GeometryKit3D.softSheepFoldMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addASFLeaves(on root: SCNNode) {
        if root.childNode(withName: "htASFLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htASFLeaves"
        let p = WorldCoords3D.place(.house)
        for i in 0..<5 {
            let l = GeometryKit3D.softSheepFoldMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addASFBees(on root: SCNNode) {
        if root.childNode(withName: "htASFBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htASFBees"
        let p = WorldCoords3D.place(.house)
        for i in 0..<3 {
            let b = GeometryKit3D.softSheepFoldMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addASFDew(on root: SCNNode) {
        if root.childNode(withName: "htASFDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htASFDew"
        let p = WorldCoords3D.place(.house)
        for i in 0..<4 {
            let d = GeometryKit3D.softSheepFoldMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addASFGrass(on root: SCNNode) {
        if root.childNode(withName: "htASFGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htASFGrass"
        let p = WorldCoords3D.place(.house)
        for i in 0..<5 {
            let g = GeometryKit3D.softSheepFoldMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addASFButterfly(on root: SCNNode) {
        if root.childNode(withName: "htASFButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htASFButterfly"
        let p = WorldCoords3D.place(.house)
        for i in 0..<2 {
            let b = GeometryKit3D.softSheepFoldMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addASFStone(on root: SCNNode) {
        if root.childNode(withName: "htASFStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htASFStone"
        let p = WorldCoords3D.place(.house)
        for i in 0..<3 {
            let st = GeometryKit3D.softSheepFoldMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addASFSoil(on root: SCNNode) {
        if root.childNode(withName: "htASFSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htASFSoil"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softSheepFoldMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addASFCloth(on root: SCNNode) {
        if root.childNode(withName: "htASFCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htASFCloth"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softSheepFoldMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addASFBase(on root: SCNNode) {
        if root.childNode(withName: "htASFBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htASFBase"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softSheepFoldMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addASFShadow(on root: SCNNode) {
        if root.childNode(withName: "htASFShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htASFShadow"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softSheepFoldMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftSheepFoldMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
