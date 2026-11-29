import SceneKit
import UIKit

/// Soft HT SoftSashClockBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftSashClockBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addITFBlooms(on: root)
        addITFStems(on: root)
        addITFLeaves(on: root)
        addITFBees(on: root)
        addITFDew(on: root)
        addITFGrass(on: root)
        addITFButterfly(on: root)
        addITFStone(on: root)
        addITFSoil(on: root)
        addITFCloth(on: root)
        addITFBase(on: root)
        addITFShadow(on: root)
        polishSoftSashClockBarnMossCrestMaterials(on: root)
    }

    private static func addITFBlooms(on root: SCNNode) {
        if root.childNode(withName: "htITFBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htITFBlooms"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let b = GeometryKit3D.softSashClockBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addITFStems(on root: SCNNode) {
        if root.childNode(withName: "htITFStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htITFStems"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let st = GeometryKit3D.softSashClockBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addITFLeaves(on root: SCNNode) {
        if root.childNode(withName: "htITFLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htITFLeaves"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let l = GeometryKit3D.softSashClockBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addITFBees(on root: SCNNode) {
        if root.childNode(withName: "htITFBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htITFBees"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let b = GeometryKit3D.softSashClockBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addITFDew(on root: SCNNode) {
        if root.childNode(withName: "htITFDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htITFDew"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<4 {
            let d = GeometryKit3D.softSashClockBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addITFGrass(on root: SCNNode) {
        if root.childNode(withName: "htITFGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htITFGrass"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let g = GeometryKit3D.softSashClockBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addITFButterfly(on root: SCNNode) {
        if root.childNode(withName: "htITFButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htITFButterfly"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<2 {
            let b = GeometryKit3D.softSashClockBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addITFStone(on root: SCNNode) {
        if root.childNode(withName: "htITFStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htITFStone"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let st = GeometryKit3D.softSashClockBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addITFSoil(on root: SCNNode) {
        if root.childNode(withName: "htITFSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htITFSoil"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softSashClockBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addITFCloth(on root: SCNNode) {
        if root.childNode(withName: "htITFCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htITFCloth"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softSashClockBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addITFBase(on root: SCNNode) {
        if root.childNode(withName: "htITFBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htITFBase"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softSashClockBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addITFShadow(on root: SCNNode) {
        if root.childNode(withName: "htITFShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htITFShadow"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softSashClockBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftSashClockBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
