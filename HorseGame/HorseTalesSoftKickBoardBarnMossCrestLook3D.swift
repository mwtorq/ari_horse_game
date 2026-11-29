import SceneKit
import UIKit

/// Soft HT SoftKickBoardBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftKickBoardBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addFQPBlooms(on: root)
        addFQPStems(on: root)
        addFQPLeaves(on: root)
        addFQPBees(on: root)
        addFQPDew(on: root)
        addFQPGrass(on: root)
        addFQPButterfly(on: root)
        addFQPStone(on: root)
        addFQPSoil(on: root)
        addFQPCloth(on: root)
        addFQPBase(on: root)
        addFQPShadow(on: root)
        polishSoftKickBoardBarnMossCrestMaterials(on: root)
    }

    private static func addFQPBlooms(on root: SCNNode) {
        if root.childNode(withName: "htFQPBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFQPBlooms"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let b = GeometryKit3D.softKickBoardBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFQPStems(on root: SCNNode) {
        if root.childNode(withName: "htFQPStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFQPStems"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let st = GeometryKit3D.softKickBoardBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFQPLeaves(on root: SCNNode) {
        if root.childNode(withName: "htFQPLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFQPLeaves"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let l = GeometryKit3D.softKickBoardBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addFQPBees(on root: SCNNode) {
        if root.childNode(withName: "htFQPBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFQPBees"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let b = GeometryKit3D.softKickBoardBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFQPDew(on root: SCNNode) {
        if root.childNode(withName: "htFQPDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFQPDew"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<4 {
            let d = GeometryKit3D.softKickBoardBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addFQPGrass(on root: SCNNode) {
        if root.childNode(withName: "htFQPGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFQPGrass"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let g = GeometryKit3D.softKickBoardBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addFQPButterfly(on root: SCNNode) {
        if root.childNode(withName: "htFQPButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFQPButterfly"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<2 {
            let b = GeometryKit3D.softKickBoardBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFQPStone(on root: SCNNode) {
        if root.childNode(withName: "htFQPStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFQPStone"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let st = GeometryKit3D.softKickBoardBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFQPSoil(on root: SCNNode) {
        if root.childNode(withName: "htFQPSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFQPSoil"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softKickBoardBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFQPCloth(on root: SCNNode) {
        if root.childNode(withName: "htFQPCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFQPCloth"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softKickBoardBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFQPBase(on root: SCNNode) {
        if root.childNode(withName: "htFQPBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFQPBase"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softKickBoardBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFQPShadow(on root: SCNNode) {
        if root.childNode(withName: "htFQPShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFQPShadow"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softKickBoardBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftKickBoardBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
