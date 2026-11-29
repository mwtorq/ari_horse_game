import SceneKit
import UIKit

/// Soft HT SoftTrainingForkMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftTrainingForkMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addBVSBlooms(on: root)
        addBVSStems(on: root)
        addBVSLeaves(on: root)
        addBVSBees(on: root)
        addBVSDew(on: root)
        addBVSGrass(on: root)
        addBVSButterfly(on: root)
        addBVSStone(on: root)
        addBVSSoil(on: root)
        addBVSCloth(on: root)
        addBVSBase(on: root)
        addBVSShadow(on: root)
        polishSoftTrainingForkMossCrestMaterials(on: root)
    }

    private static func addBVSBlooms(on root: SCNNode) {
        if root.childNode(withName: "htBVSBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBVSBlooms"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let b = GeometryKit3D.softTrainingForkMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBVSStems(on root: SCNNode) {
        if root.childNode(withName: "htBVSStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBVSStems"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let st = GeometryKit3D.softTrainingForkMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBVSLeaves(on root: SCNNode) {
        if root.childNode(withName: "htBVSLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBVSLeaves"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let l = GeometryKit3D.softTrainingForkMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addBVSBees(on root: SCNNode) {
        if root.childNode(withName: "htBVSBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBVSBees"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let b = GeometryKit3D.softTrainingForkMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBVSDew(on root: SCNNode) {
        if root.childNode(withName: "htBVSDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBVSDew"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<4 {
            let d = GeometryKit3D.softTrainingForkMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addBVSGrass(on root: SCNNode) {
        if root.childNode(withName: "htBVSGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBVSGrass"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let g = GeometryKit3D.softTrainingForkMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addBVSButterfly(on root: SCNNode) {
        if root.childNode(withName: "htBVSButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBVSButterfly"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<2 {
            let b = GeometryKit3D.softTrainingForkMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBVSStone(on root: SCNNode) {
        if root.childNode(withName: "htBVSStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBVSStone"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let st = GeometryKit3D.softTrainingForkMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBVSSoil(on root: SCNNode) {
        if root.childNode(withName: "htBVSSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBVSSoil"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softTrainingForkMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBVSCloth(on root: SCNNode) {
        if root.childNode(withName: "htBVSCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBVSCloth"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softTrainingForkMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBVSBase(on root: SCNNode) {
        if root.childNode(withName: "htBVSBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBVSBase"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softTrainingForkMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBVSShadow(on root: SCNNode) {
        if root.childNode(withName: "htBVSShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBVSShadow"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softTrainingForkMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftTrainingForkMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
