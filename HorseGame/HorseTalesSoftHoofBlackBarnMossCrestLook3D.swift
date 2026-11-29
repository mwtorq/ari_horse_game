import SceneKit
import UIKit

/// Soft HT SoftHoofBlackBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftHoofBlackBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addFSVBlooms(on: root)
        addFSVStems(on: root)
        addFSVLeaves(on: root)
        addFSVBees(on: root)
        addFSVDew(on: root)
        addFSVGrass(on: root)
        addFSVButterfly(on: root)
        addFSVStone(on: root)
        addFSVSoil(on: root)
        addFSVCloth(on: root)
        addFSVBase(on: root)
        addFSVShadow(on: root)
        polishSoftHoofBlackBarnMossCrestMaterials(on: root)
    }

    private static func addFSVBlooms(on root: SCNNode) {
        if root.childNode(withName: "htFSVBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFSVBlooms"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let b = GeometryKit3D.softHoofBlackBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFSVStems(on root: SCNNode) {
        if root.childNode(withName: "htFSVStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFSVStems"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let st = GeometryKit3D.softHoofBlackBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFSVLeaves(on root: SCNNode) {
        if root.childNode(withName: "htFSVLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFSVLeaves"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let l = GeometryKit3D.softHoofBlackBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addFSVBees(on root: SCNNode) {
        if root.childNode(withName: "htFSVBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFSVBees"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let b = GeometryKit3D.softHoofBlackBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFSVDew(on root: SCNNode) {
        if root.childNode(withName: "htFSVDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFSVDew"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<4 {
            let d = GeometryKit3D.softHoofBlackBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addFSVGrass(on root: SCNNode) {
        if root.childNode(withName: "htFSVGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFSVGrass"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let g = GeometryKit3D.softHoofBlackBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addFSVButterfly(on root: SCNNode) {
        if root.childNode(withName: "htFSVButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFSVButterfly"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<2 {
            let b = GeometryKit3D.softHoofBlackBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFSVStone(on root: SCNNode) {
        if root.childNode(withName: "htFSVStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFSVStone"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let st = GeometryKit3D.softHoofBlackBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFSVSoil(on root: SCNNode) {
        if root.childNode(withName: "htFSVSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFSVSoil"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softHoofBlackBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFSVCloth(on root: SCNNode) {
        if root.childNode(withName: "htFSVCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFSVCloth"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softHoofBlackBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFSVBase(on root: SCNNode) {
        if root.childNode(withName: "htFSVBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFSVBase"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softHoofBlackBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFSVShadow(on root: SCNNode) {
        if root.childNode(withName: "htFSVShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFSVShadow"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softHoofBlackBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftHoofBlackBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
