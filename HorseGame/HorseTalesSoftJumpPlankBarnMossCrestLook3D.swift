import SceneKit
import UIKit

/// Soft HT SoftJumpPlankBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftJumpPlankBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addHERBlooms(on: root)
        addHERStems(on: root)
        addHERLeaves(on: root)
        addHERBees(on: root)
        addHERDew(on: root)
        addHERGrass(on: root)
        addHERButterfly(on: root)
        addHERStone(on: root)
        addHERSoil(on: root)
        addHERCloth(on: root)
        addHERBase(on: root)
        addHERShadow(on: root)
        polishSoftJumpPlankBarnMossCrestMaterials(on: root)
    }

    private static func addHERBlooms(on root: SCNNode) {
        if root.childNode(withName: "htHERBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHERBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softJumpPlankBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHERStems(on root: SCNNode) {
        if root.childNode(withName: "htHERStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHERStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softJumpPlankBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHERLeaves(on root: SCNNode) {
        if root.childNode(withName: "htHERLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHERLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softJumpPlankBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addHERBees(on root: SCNNode) {
        if root.childNode(withName: "htHERBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHERBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softJumpPlankBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHERDew(on root: SCNNode) {
        if root.childNode(withName: "htHERDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHERDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softJumpPlankBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addHERGrass(on root: SCNNode) {
        if root.childNode(withName: "htHERGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHERGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softJumpPlankBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addHERButterfly(on root: SCNNode) {
        if root.childNode(withName: "htHERButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHERButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softJumpPlankBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHERStone(on root: SCNNode) {
        if root.childNode(withName: "htHERStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHERStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softJumpPlankBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHERSoil(on root: SCNNode) {
        if root.childNode(withName: "htHERSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHERSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softJumpPlankBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHERCloth(on root: SCNNode) {
        if root.childNode(withName: "htHERCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHERCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softJumpPlankBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHERBase(on root: SCNNode) {
        if root.childNode(withName: "htHERBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHERBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softJumpPlankBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHERShadow(on root: SCNNode) {
        if root.childNode(withName: "htHERShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHERShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softJumpPlankBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftJumpPlankBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
