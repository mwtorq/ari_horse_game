import SceneKit
import UIKit

/// Soft HT SoftLN2DewarBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftLN2DewarBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addGCFBlooms(on: root)
        addGCFStems(on: root)
        addGCFLeaves(on: root)
        addGCFBees(on: root)
        addGCFDew(on: root)
        addGCFGrass(on: root)
        addGCFButterfly(on: root)
        addGCFStone(on: root)
        addGCFSoil(on: root)
        addGCFCloth(on: root)
        addGCFBase(on: root)
        addGCFShadow(on: root)
        polishSoftLN2DewarBarnMossCrestMaterials(on: root)
    }

    private static func addGCFBlooms(on root: SCNNode) {
        if root.childNode(withName: "htGCFBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGCFBlooms"
        let p = WorldCoords3D.place(.house)
        for i in 0..<8 {
            let b = GeometryKit3D.softLN2DewarBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGCFStems(on root: SCNNode) {
        if root.childNode(withName: "htGCFStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGCFStems"
        let p = WorldCoords3D.place(.house)
        for i in 0..<8 {
            let st = GeometryKit3D.softLN2DewarBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGCFLeaves(on root: SCNNode) {
        if root.childNode(withName: "htGCFLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGCFLeaves"
        let p = WorldCoords3D.place(.house)
        for i in 0..<5 {
            let l = GeometryKit3D.softLN2DewarBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addGCFBees(on root: SCNNode) {
        if root.childNode(withName: "htGCFBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGCFBees"
        let p = WorldCoords3D.place(.house)
        for i in 0..<3 {
            let b = GeometryKit3D.softLN2DewarBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGCFDew(on root: SCNNode) {
        if root.childNode(withName: "htGCFDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGCFDew"
        let p = WorldCoords3D.place(.house)
        for i in 0..<4 {
            let d = GeometryKit3D.softLN2DewarBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addGCFGrass(on root: SCNNode) {
        if root.childNode(withName: "htGCFGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGCFGrass"
        let p = WorldCoords3D.place(.house)
        for i in 0..<5 {
            let g = GeometryKit3D.softLN2DewarBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addGCFButterfly(on root: SCNNode) {
        if root.childNode(withName: "htGCFButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGCFButterfly"
        let p = WorldCoords3D.place(.house)
        for i in 0..<2 {
            let b = GeometryKit3D.softLN2DewarBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGCFStone(on root: SCNNode) {
        if root.childNode(withName: "htGCFStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGCFStone"
        let p = WorldCoords3D.place(.house)
        for i in 0..<3 {
            let st = GeometryKit3D.softLN2DewarBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGCFSoil(on root: SCNNode) {
        if root.childNode(withName: "htGCFSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGCFSoil"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softLN2DewarBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGCFCloth(on root: SCNNode) {
        if root.childNode(withName: "htGCFCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGCFCloth"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softLN2DewarBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGCFBase(on root: SCNNode) {
        if root.childNode(withName: "htGCFBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGCFBase"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softLN2DewarBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGCFShadow(on root: SCNNode) {
        if root.childNode(withName: "htGCFShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGCFShadow"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softLN2DewarBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftLN2DewarBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
