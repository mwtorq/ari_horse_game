import SceneKit
import UIKit

/// Soft HT SoftBarnSkylightMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftBarnSkylightMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addGOFBlooms(on: root)
        addGOFStems(on: root)
        addGOFLeaves(on: root)
        addGOFBees(on: root)
        addGOFDew(on: root)
        addGOFGrass(on: root)
        addGOFButterfly(on: root)
        addGOFStone(on: root)
        addGOFSoil(on: root)
        addGOFCloth(on: root)
        addGOFBase(on: root)
        addGOFShadow(on: root)
        polishSoftBarnSkylightMossCrestMaterials(on: root)
    }

    private static func addGOFBlooms(on root: SCNNode) {
        if root.childNode(withName: "htGOFBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGOFBlooms"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let b = GeometryKit3D.softBarnSkylightMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGOFStems(on root: SCNNode) {
        if root.childNode(withName: "htGOFStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGOFStems"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let st = GeometryKit3D.softBarnSkylightMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGOFLeaves(on root: SCNNode) {
        if root.childNode(withName: "htGOFLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGOFLeaves"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let l = GeometryKit3D.softBarnSkylightMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addGOFBees(on root: SCNNode) {
        if root.childNode(withName: "htGOFBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGOFBees"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let b = GeometryKit3D.softBarnSkylightMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGOFDew(on root: SCNNode) {
        if root.childNode(withName: "htGOFDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGOFDew"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<4 {
            let d = GeometryKit3D.softBarnSkylightMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addGOFGrass(on root: SCNNode) {
        if root.childNode(withName: "htGOFGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGOFGrass"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let g = GeometryKit3D.softBarnSkylightMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addGOFButterfly(on root: SCNNode) {
        if root.childNode(withName: "htGOFButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGOFButterfly"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<2 {
            let b = GeometryKit3D.softBarnSkylightMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGOFStone(on root: SCNNode) {
        if root.childNode(withName: "htGOFStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGOFStone"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let st = GeometryKit3D.softBarnSkylightMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGOFSoil(on root: SCNNode) {
        if root.childNode(withName: "htGOFSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGOFSoil"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softBarnSkylightMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGOFCloth(on root: SCNNode) {
        if root.childNode(withName: "htGOFCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGOFCloth"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softBarnSkylightMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGOFBase(on root: SCNNode) {
        if root.childNode(withName: "htGOFBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGOFBase"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softBarnSkylightMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGOFShadow(on root: SCNNode) {
        if root.childNode(withName: "htGOFShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGOFShadow"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softBarnSkylightMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftBarnSkylightMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
