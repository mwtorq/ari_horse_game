import SceneKit
import UIKit

/// Soft HT SoftCondorNestMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftCondorNestMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addBKFBlooms(on: root)
        addBKFStems(on: root)
        addBKFLeaves(on: root)
        addBKFBees(on: root)
        addBKFDew(on: root)
        addBKFGrass(on: root)
        addBKFButterfly(on: root)
        addBKFStone(on: root)
        addBKFSoil(on: root)
        addBKFCloth(on: root)
        addBKFBase(on: root)
        addBKFShadow(on: root)
        polishSoftCondorNestMossCrestMaterials(on: root)
    }

    private static func addBKFBlooms(on root: SCNNode) {
        if root.childNode(withName: "htBKFBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBKFBlooms"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let b = GeometryKit3D.softCondorNestMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBKFStems(on root: SCNNode) {
        if root.childNode(withName: "htBKFStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBKFStems"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let st = GeometryKit3D.softCondorNestMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBKFLeaves(on root: SCNNode) {
        if root.childNode(withName: "htBKFLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBKFLeaves"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let l = GeometryKit3D.softCondorNestMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addBKFBees(on root: SCNNode) {
        if root.childNode(withName: "htBKFBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBKFBees"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let b = GeometryKit3D.softCondorNestMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBKFDew(on root: SCNNode) {
        if root.childNode(withName: "htBKFDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBKFDew"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<4 {
            let d = GeometryKit3D.softCondorNestMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addBKFGrass(on root: SCNNode) {
        if root.childNode(withName: "htBKFGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBKFGrass"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let g = GeometryKit3D.softCondorNestMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addBKFButterfly(on root: SCNNode) {
        if root.childNode(withName: "htBKFButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBKFButterfly"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<2 {
            let b = GeometryKit3D.softCondorNestMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBKFStone(on root: SCNNode) {
        if root.childNode(withName: "htBKFStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBKFStone"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let st = GeometryKit3D.softCondorNestMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBKFSoil(on root: SCNNode) {
        if root.childNode(withName: "htBKFSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBKFSoil"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softCondorNestMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBKFCloth(on root: SCNNode) {
        if root.childNode(withName: "htBKFCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBKFCloth"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softCondorNestMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBKFBase(on root: SCNNode) {
        if root.childNode(withName: "htBKFBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBKFBase"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softCondorNestMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBKFShadow(on root: SCNNode) {
        if root.childNode(withName: "htBKFShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBKFShadow"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softCondorNestMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftCondorNestMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
