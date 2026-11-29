import SceneKit
import UIKit

/// Soft HT SoftClawHammerMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftClawHammerMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addDAFBlooms(on: root)
        addDAFStems(on: root)
        addDAFLeaves(on: root)
        addDAFBees(on: root)
        addDAFDew(on: root)
        addDAFGrass(on: root)
        addDAFButterfly(on: root)
        addDAFStone(on: root)
        addDAFSoil(on: root)
        addDAFCloth(on: root)
        addDAFBase(on: root)
        addDAFShadow(on: root)
        polishSoftClawHammerMossCrestMaterials(on: root)
    }

    private static func addDAFBlooms(on root: SCNNode) {
        if root.childNode(withName: "htDAFBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDAFBlooms"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let b = GeometryKit3D.softClawHammerMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDAFStems(on root: SCNNode) {
        if root.childNode(withName: "htDAFStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDAFStems"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let st = GeometryKit3D.softClawHammerMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDAFLeaves(on root: SCNNode) {
        if root.childNode(withName: "htDAFLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDAFLeaves"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let l = GeometryKit3D.softClawHammerMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addDAFBees(on root: SCNNode) {
        if root.childNode(withName: "htDAFBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDAFBees"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let b = GeometryKit3D.softClawHammerMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDAFDew(on root: SCNNode) {
        if root.childNode(withName: "htDAFDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDAFDew"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<4 {
            let d = GeometryKit3D.softClawHammerMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addDAFGrass(on root: SCNNode) {
        if root.childNode(withName: "htDAFGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDAFGrass"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let g = GeometryKit3D.softClawHammerMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addDAFButterfly(on root: SCNNode) {
        if root.childNode(withName: "htDAFButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDAFButterfly"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<2 {
            let b = GeometryKit3D.softClawHammerMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDAFStone(on root: SCNNode) {
        if root.childNode(withName: "htDAFStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDAFStone"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let st = GeometryKit3D.softClawHammerMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDAFSoil(on root: SCNNode) {
        if root.childNode(withName: "htDAFSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDAFSoil"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softClawHammerMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDAFCloth(on root: SCNNode) {
        if root.childNode(withName: "htDAFCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDAFCloth"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softClawHammerMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDAFBase(on root: SCNNode) {
        if root.childNode(withName: "htDAFBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDAFBase"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softClawHammerMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDAFShadow(on root: SCNNode) {
        if root.childNode(withName: "htDAFShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDAFShadow"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softClawHammerMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftClawHammerMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
