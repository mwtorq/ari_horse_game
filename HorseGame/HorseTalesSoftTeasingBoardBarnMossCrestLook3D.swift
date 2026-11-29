import SceneKit
import UIKit

/// Soft HT SoftTeasingBoardBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftTeasingBoardBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addGBPBlooms(on: root)
        addGBPStems(on: root)
        addGBPLeaves(on: root)
        addGBPBees(on: root)
        addGBPDew(on: root)
        addGBPGrass(on: root)
        addGBPButterfly(on: root)
        addGBPStone(on: root)
        addGBPSoil(on: root)
        addGBPCloth(on: root)
        addGBPBase(on: root)
        addGBPShadow(on: root)
        polishSoftTeasingBoardBarnMossCrestMaterials(on: root)
    }

    private static func addGBPBlooms(on root: SCNNode) {
        if root.childNode(withName: "htGBPBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGBPBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softTeasingBoardBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGBPStems(on root: SCNNode) {
        if root.childNode(withName: "htGBPStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGBPStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softTeasingBoardBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGBPLeaves(on root: SCNNode) {
        if root.childNode(withName: "htGBPLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGBPLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softTeasingBoardBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addGBPBees(on root: SCNNode) {
        if root.childNode(withName: "htGBPBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGBPBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softTeasingBoardBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGBPDew(on root: SCNNode) {
        if root.childNode(withName: "htGBPDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGBPDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softTeasingBoardBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addGBPGrass(on root: SCNNode) {
        if root.childNode(withName: "htGBPGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGBPGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softTeasingBoardBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addGBPButterfly(on root: SCNNode) {
        if root.childNode(withName: "htGBPButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGBPButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softTeasingBoardBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGBPStone(on root: SCNNode) {
        if root.childNode(withName: "htGBPStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGBPStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softTeasingBoardBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGBPSoil(on root: SCNNode) {
        if root.childNode(withName: "htGBPSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGBPSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softTeasingBoardBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGBPCloth(on root: SCNNode) {
        if root.childNode(withName: "htGBPCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGBPCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softTeasingBoardBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGBPBase(on root: SCNNode) {
        if root.childNode(withName: "htGBPBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGBPBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softTeasingBoardBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGBPShadow(on root: SCNNode) {
        if root.childNode(withName: "htGBPShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGBPShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softTeasingBoardBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftTeasingBoardBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
