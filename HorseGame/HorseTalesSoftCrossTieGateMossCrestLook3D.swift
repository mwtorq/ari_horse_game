import SceneKit
import UIKit

/// Soft HT SoftCrossTieGateMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftCrossTieGateMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addFWTBlooms(on: root)
        addFWTStems(on: root)
        addFWTLeaves(on: root)
        addFWTBees(on: root)
        addFWTDew(on: root)
        addFWTGrass(on: root)
        addFWTButterfly(on: root)
        addFWTStone(on: root)
        addFWTSoil(on: root)
        addFWTCloth(on: root)
        addFWTBase(on: root)
        addFWTShadow(on: root)
        polishSoftCrossTieGateMossCrestMaterials(on: root)
    }

    private static func addFWTBlooms(on root: SCNNode) {
        if root.childNode(withName: "htFWTBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFWTBlooms"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let b = GeometryKit3D.softCrossTieGateMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFWTStems(on root: SCNNode) {
        if root.childNode(withName: "htFWTStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFWTStems"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let st = GeometryKit3D.softCrossTieGateMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFWTLeaves(on root: SCNNode) {
        if root.childNode(withName: "htFWTLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFWTLeaves"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let l = GeometryKit3D.softCrossTieGateMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addFWTBees(on root: SCNNode) {
        if root.childNode(withName: "htFWTBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFWTBees"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let b = GeometryKit3D.softCrossTieGateMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFWTDew(on root: SCNNode) {
        if root.childNode(withName: "htFWTDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFWTDew"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<4 {
            let d = GeometryKit3D.softCrossTieGateMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addFWTGrass(on root: SCNNode) {
        if root.childNode(withName: "htFWTGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFWTGrass"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let g = GeometryKit3D.softCrossTieGateMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addFWTButterfly(on root: SCNNode) {
        if root.childNode(withName: "htFWTButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFWTButterfly"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<2 {
            let b = GeometryKit3D.softCrossTieGateMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFWTStone(on root: SCNNode) {
        if root.childNode(withName: "htFWTStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFWTStone"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let st = GeometryKit3D.softCrossTieGateMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFWTSoil(on root: SCNNode) {
        if root.childNode(withName: "htFWTSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFWTSoil"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softCrossTieGateMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFWTCloth(on root: SCNNode) {
        if root.childNode(withName: "htFWTCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFWTCloth"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softCrossTieGateMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFWTBase(on root: SCNNode) {
        if root.childNode(withName: "htFWTBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFWTBase"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softCrossTieGateMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFWTShadow(on root: SCNNode) {
        if root.childNode(withName: "htFWTShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFWTShadow"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softCrossTieGateMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftCrossTieGateMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
