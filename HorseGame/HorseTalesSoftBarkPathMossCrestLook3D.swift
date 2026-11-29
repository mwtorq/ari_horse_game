import SceneKit
import UIKit

/// Soft HT SoftBarkPathMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftBarkPathMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addARFBlooms(on: root)
        addARFStems(on: root)
        addARFLeaves(on: root)
        addARFBees(on: root)
        addARFDew(on: root)
        addARFGrass(on: root)
        addARFButterfly(on: root)
        addARFStone(on: root)
        addARFSoil(on: root)
        addARFCloth(on: root)
        addARFBase(on: root)
        addARFShadow(on: root)
        polishSoftBarkPathMossCrestMaterials(on: root)
    }

    private static func addARFBlooms(on root: SCNNode) {
        if root.childNode(withName: "htARFBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htARFBlooms"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let b = GeometryKit3D.softBarkPathMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addARFStems(on root: SCNNode) {
        if root.childNode(withName: "htARFStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htARFStems"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let st = GeometryKit3D.softBarkPathMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addARFLeaves(on root: SCNNode) {
        if root.childNode(withName: "htARFLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htARFLeaves"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let l = GeometryKit3D.softBarkPathMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addARFBees(on root: SCNNode) {
        if root.childNode(withName: "htARFBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htARFBees"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let b = GeometryKit3D.softBarkPathMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addARFDew(on root: SCNNode) {
        if root.childNode(withName: "htARFDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htARFDew"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<4 {
            let d = GeometryKit3D.softBarkPathMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addARFGrass(on root: SCNNode) {
        if root.childNode(withName: "htARFGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htARFGrass"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let g = GeometryKit3D.softBarkPathMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addARFButterfly(on root: SCNNode) {
        if root.childNode(withName: "htARFButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htARFButterfly"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<2 {
            let b = GeometryKit3D.softBarkPathMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addARFStone(on root: SCNNode) {
        if root.childNode(withName: "htARFStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htARFStone"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let st = GeometryKit3D.softBarkPathMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addARFSoil(on root: SCNNode) {
        if root.childNode(withName: "htARFSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htARFSoil"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softBarkPathMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addARFCloth(on root: SCNNode) {
        if root.childNode(withName: "htARFCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htARFCloth"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softBarkPathMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addARFBase(on root: SCNNode) {
        if root.childNode(withName: "htARFBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htARFBase"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softBarkPathMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addARFShadow(on root: SCNNode) {
        if root.childNode(withName: "htARFShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htARFShadow"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softBarkPathMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftBarkPathMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
