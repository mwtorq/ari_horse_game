import SceneKit
import UIKit

/// Soft HT SoftWashRackMirrorMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftWashRackMirrorMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addHFSBlooms(on: root)
        addHFSStems(on: root)
        addHFSLeaves(on: root)
        addHFSBees(on: root)
        addHFSDew(on: root)
        addHFSGrass(on: root)
        addHFSButterfly(on: root)
        addHFSStone(on: root)
        addHFSSoil(on: root)
        addHFSCloth(on: root)
        addHFSBase(on: root)
        addHFSShadow(on: root)
        polishSoftWashRackMirrorMossCrestMaterials(on: root)
    }

    private static func addHFSBlooms(on root: SCNNode) {
        if root.childNode(withName: "htHFSBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHFSBlooms"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let b = GeometryKit3D.softWashRackMirrorMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHFSStems(on root: SCNNode) {
        if root.childNode(withName: "htHFSStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHFSStems"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let st = GeometryKit3D.softWashRackMirrorMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHFSLeaves(on root: SCNNode) {
        if root.childNode(withName: "htHFSLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHFSLeaves"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let l = GeometryKit3D.softWashRackMirrorMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addHFSBees(on root: SCNNode) {
        if root.childNode(withName: "htHFSBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHFSBees"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let b = GeometryKit3D.softWashRackMirrorMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHFSDew(on root: SCNNode) {
        if root.childNode(withName: "htHFSDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHFSDew"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<4 {
            let d = GeometryKit3D.softWashRackMirrorMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addHFSGrass(on root: SCNNode) {
        if root.childNode(withName: "htHFSGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHFSGrass"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let g = GeometryKit3D.softWashRackMirrorMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addHFSButterfly(on root: SCNNode) {
        if root.childNode(withName: "htHFSButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHFSButterfly"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<2 {
            let b = GeometryKit3D.softWashRackMirrorMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHFSStone(on root: SCNNode) {
        if root.childNode(withName: "htHFSStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHFSStone"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let st = GeometryKit3D.softWashRackMirrorMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHFSSoil(on root: SCNNode) {
        if root.childNode(withName: "htHFSSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHFSSoil"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softWashRackMirrorMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHFSCloth(on root: SCNNode) {
        if root.childNode(withName: "htHFSCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHFSCloth"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softWashRackMirrorMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHFSBase(on root: SCNNode) {
        if root.childNode(withName: "htHFSBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHFSBase"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softWashRackMirrorMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHFSShadow(on root: SCNNode) {
        if root.childNode(withName: "htHFSShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHFSShadow"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softWashRackMirrorMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftWashRackMirrorMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
