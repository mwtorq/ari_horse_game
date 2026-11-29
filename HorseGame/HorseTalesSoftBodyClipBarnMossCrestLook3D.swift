import SceneKit
import UIKit

/// Soft HT SoftBodyClipBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftBodyClipBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addFSCBlooms(on: root)
        addFSCStems(on: root)
        addFSCLeaves(on: root)
        addFSCBees(on: root)
        addFSCDew(on: root)
        addFSCGrass(on: root)
        addFSCButterfly(on: root)
        addFSCStone(on: root)
        addFSCSoil(on: root)
        addFSCCloth(on: root)
        addFSCBase(on: root)
        addFSCShadow(on: root)
        polishSoftBodyClipBarnMossCrestMaterials(on: root)
    }

    private static func addFSCBlooms(on root: SCNNode) {
        if root.childNode(withName: "htFSCBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFSCBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softBodyClipBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFSCStems(on root: SCNNode) {
        if root.childNode(withName: "htFSCStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFSCStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softBodyClipBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFSCLeaves(on root: SCNNode) {
        if root.childNode(withName: "htFSCLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFSCLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softBodyClipBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addFSCBees(on root: SCNNode) {
        if root.childNode(withName: "htFSCBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFSCBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softBodyClipBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFSCDew(on root: SCNNode) {
        if root.childNode(withName: "htFSCDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFSCDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softBodyClipBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addFSCGrass(on root: SCNNode) {
        if root.childNode(withName: "htFSCGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFSCGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softBodyClipBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addFSCButterfly(on root: SCNNode) {
        if root.childNode(withName: "htFSCButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFSCButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softBodyClipBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFSCStone(on root: SCNNode) {
        if root.childNode(withName: "htFSCStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFSCStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softBodyClipBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFSCSoil(on root: SCNNode) {
        if root.childNode(withName: "htFSCSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFSCSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softBodyClipBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFSCCloth(on root: SCNNode) {
        if root.childNode(withName: "htFSCCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFSCCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softBodyClipBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFSCBase(on root: SCNNode) {
        if root.childNode(withName: "htFSCBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFSCBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softBodyClipBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFSCShadow(on root: SCNNode) {
        if root.childNode(withName: "htFSCShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFSCShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softBodyClipBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftBodyClipBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
