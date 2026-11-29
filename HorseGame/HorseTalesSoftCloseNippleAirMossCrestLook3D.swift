import SceneKit
import UIKit

/// Soft HT SoftCloseNippleAirMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftCloseNippleAirMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addENFBlooms(on: root)
        addENFStems(on: root)
        addENFLeaves(on: root)
        addENFBees(on: root)
        addENFDew(on: root)
        addENFGrass(on: root)
        addENFButterfly(on: root)
        addENFStone(on: root)
        addENFSoil(on: root)
        addENFCloth(on: root)
        addENFBase(on: root)
        addENFShadow(on: root)
        polishSoftCloseNippleAirMossCrestMaterials(on: root)
    }

    private static func addENFBlooms(on root: SCNNode) {
        if root.childNode(withName: "htENFBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htENFBlooms"
        let p = WorldCoords3D.place(.house)
        for i in 0..<8 {
            let b = GeometryKit3D.softCloseNippleAirMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addENFStems(on root: SCNNode) {
        if root.childNode(withName: "htENFStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htENFStems"
        let p = WorldCoords3D.place(.house)
        for i in 0..<8 {
            let st = GeometryKit3D.softCloseNippleAirMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addENFLeaves(on root: SCNNode) {
        if root.childNode(withName: "htENFLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htENFLeaves"
        let p = WorldCoords3D.place(.house)
        for i in 0..<5 {
            let l = GeometryKit3D.softCloseNippleAirMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addENFBees(on root: SCNNode) {
        if root.childNode(withName: "htENFBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htENFBees"
        let p = WorldCoords3D.place(.house)
        for i in 0..<3 {
            let b = GeometryKit3D.softCloseNippleAirMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addENFDew(on root: SCNNode) {
        if root.childNode(withName: "htENFDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htENFDew"
        let p = WorldCoords3D.place(.house)
        for i in 0..<4 {
            let d = GeometryKit3D.softCloseNippleAirMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addENFGrass(on root: SCNNode) {
        if root.childNode(withName: "htENFGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htENFGrass"
        let p = WorldCoords3D.place(.house)
        for i in 0..<5 {
            let g = GeometryKit3D.softCloseNippleAirMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addENFButterfly(on root: SCNNode) {
        if root.childNode(withName: "htENFButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htENFButterfly"
        let p = WorldCoords3D.place(.house)
        for i in 0..<2 {
            let b = GeometryKit3D.softCloseNippleAirMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addENFStone(on root: SCNNode) {
        if root.childNode(withName: "htENFStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htENFStone"
        let p = WorldCoords3D.place(.house)
        for i in 0..<3 {
            let st = GeometryKit3D.softCloseNippleAirMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addENFSoil(on root: SCNNode) {
        if root.childNode(withName: "htENFSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htENFSoil"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softCloseNippleAirMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addENFCloth(on root: SCNNode) {
        if root.childNode(withName: "htENFCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htENFCloth"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softCloseNippleAirMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addENFBase(on root: SCNNode) {
        if root.childNode(withName: "htENFBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htENFBase"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softCloseNippleAirMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addENFShadow(on root: SCNNode) {
        if root.childNode(withName: "htENFShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htENFShadow"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softCloseNippleAirMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftCloseNippleAirMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
