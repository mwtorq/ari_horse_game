import SceneKit
import UIKit

/// Soft HT SoftStickyTrapYellowMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftStickyTrapYellowMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addDRFBlooms(on: root)
        addDRFStems(on: root)
        addDRFLeaves(on: root)
        addDRFBees(on: root)
        addDRFDew(on: root)
        addDRFGrass(on: root)
        addDRFButterfly(on: root)
        addDRFStone(on: root)
        addDRFSoil(on: root)
        addDRFCloth(on: root)
        addDRFBase(on: root)
        addDRFShadow(on: root)
        polishSoftStickyTrapYellowMossCrestMaterials(on: root)
    }

    private static func addDRFBlooms(on root: SCNNode) {
        if root.childNode(withName: "htDRFBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDRFBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softStickyTrapYellowMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDRFStems(on root: SCNNode) {
        if root.childNode(withName: "htDRFStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDRFStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softStickyTrapYellowMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDRFLeaves(on root: SCNNode) {
        if root.childNode(withName: "htDRFLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDRFLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softStickyTrapYellowMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addDRFBees(on root: SCNNode) {
        if root.childNode(withName: "htDRFBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDRFBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softStickyTrapYellowMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDRFDew(on root: SCNNode) {
        if root.childNode(withName: "htDRFDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDRFDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softStickyTrapYellowMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addDRFGrass(on root: SCNNode) {
        if root.childNode(withName: "htDRFGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDRFGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softStickyTrapYellowMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addDRFButterfly(on root: SCNNode) {
        if root.childNode(withName: "htDRFButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDRFButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softStickyTrapYellowMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDRFStone(on root: SCNNode) {
        if root.childNode(withName: "htDRFStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDRFStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softStickyTrapYellowMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDRFSoil(on root: SCNNode) {
        if root.childNode(withName: "htDRFSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDRFSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softStickyTrapYellowMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDRFCloth(on root: SCNNode) {
        if root.childNode(withName: "htDRFCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDRFCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softStickyTrapYellowMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDRFBase(on root: SCNNode) {
        if root.childNode(withName: "htDRFBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDRFBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softStickyTrapYellowMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDRFShadow(on root: SCNNode) {
        if root.childNode(withName: "htDRFShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDRFShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softStickyTrapYellowMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftStickyTrapYellowMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
