import SceneKit
import UIKit

/// Soft HT SoftGateJumpBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftGateJumpBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addFMFBlooms(on: root)
        addFMFStems(on: root)
        addFMFLeaves(on: root)
        addFMFBees(on: root)
        addFMFDew(on: root)
        addFMFGrass(on: root)
        addFMFButterfly(on: root)
        addFMFStone(on: root)
        addFMFSoil(on: root)
        addFMFCloth(on: root)
        addFMFBase(on: root)
        addFMFShadow(on: root)
        polishSoftGateJumpBarnMossCrestMaterials(on: root)
    }

    private static func addFMFBlooms(on root: SCNNode) {
        if root.childNode(withName: "htFMFBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFMFBlooms"
        let p = WorldCoords3D.place(.house)
        for i in 0..<8 {
            let b = GeometryKit3D.softGateJumpBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFMFStems(on root: SCNNode) {
        if root.childNode(withName: "htFMFStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFMFStems"
        let p = WorldCoords3D.place(.house)
        for i in 0..<8 {
            let st = GeometryKit3D.softGateJumpBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFMFLeaves(on root: SCNNode) {
        if root.childNode(withName: "htFMFLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFMFLeaves"
        let p = WorldCoords3D.place(.house)
        for i in 0..<5 {
            let l = GeometryKit3D.softGateJumpBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addFMFBees(on root: SCNNode) {
        if root.childNode(withName: "htFMFBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFMFBees"
        let p = WorldCoords3D.place(.house)
        for i in 0..<3 {
            let b = GeometryKit3D.softGateJumpBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFMFDew(on root: SCNNode) {
        if root.childNode(withName: "htFMFDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFMFDew"
        let p = WorldCoords3D.place(.house)
        for i in 0..<4 {
            let d = GeometryKit3D.softGateJumpBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addFMFGrass(on root: SCNNode) {
        if root.childNode(withName: "htFMFGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFMFGrass"
        let p = WorldCoords3D.place(.house)
        for i in 0..<5 {
            let g = GeometryKit3D.softGateJumpBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addFMFButterfly(on root: SCNNode) {
        if root.childNode(withName: "htFMFButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFMFButterfly"
        let p = WorldCoords3D.place(.house)
        for i in 0..<2 {
            let b = GeometryKit3D.softGateJumpBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFMFStone(on root: SCNNode) {
        if root.childNode(withName: "htFMFStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFMFStone"
        let p = WorldCoords3D.place(.house)
        for i in 0..<3 {
            let st = GeometryKit3D.softGateJumpBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFMFSoil(on root: SCNNode) {
        if root.childNode(withName: "htFMFSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFMFSoil"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softGateJumpBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFMFCloth(on root: SCNNode) {
        if root.childNode(withName: "htFMFCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFMFCloth"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softGateJumpBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFMFBase(on root: SCNNode) {
        if root.childNode(withName: "htFMFBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFMFBase"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softGateJumpBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFMFShadow(on root: SCNNode) {
        if root.childNode(withName: "htFMFShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFMFShadow"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softGateJumpBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftGateJumpBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
