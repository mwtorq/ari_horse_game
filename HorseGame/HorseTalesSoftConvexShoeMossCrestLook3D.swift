import SceneKit
import UIKit

/// Soft HT SoftConvexShoeMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftConvexShoeMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addCGTBlooms(on: root)
        addCGTStems(on: root)
        addCGTLeaves(on: root)
        addCGTBees(on: root)
        addCGTDew(on: root)
        addCGTGrass(on: root)
        addCGTButterfly(on: root)
        addCGTStone(on: root)
        addCGTSoil(on: root)
        addCGTCloth(on: root)
        addCGTBase(on: root)
        addCGTShadow(on: root)
        polishSoftConvexShoeMossCrestMaterials(on: root)
    }

    private static func addCGTBlooms(on root: SCNNode) {
        if root.childNode(withName: "htCGTBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCGTBlooms"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let b = GeometryKit3D.softConvexShoeMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCGTStems(on root: SCNNode) {
        if root.childNode(withName: "htCGTStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCGTStems"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let st = GeometryKit3D.softConvexShoeMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCGTLeaves(on root: SCNNode) {
        if root.childNode(withName: "htCGTLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCGTLeaves"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let l = GeometryKit3D.softConvexShoeMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addCGTBees(on root: SCNNode) {
        if root.childNode(withName: "htCGTBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCGTBees"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let b = GeometryKit3D.softConvexShoeMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCGTDew(on root: SCNNode) {
        if root.childNode(withName: "htCGTDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCGTDew"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<4 {
            let d = GeometryKit3D.softConvexShoeMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addCGTGrass(on root: SCNNode) {
        if root.childNode(withName: "htCGTGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCGTGrass"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let g = GeometryKit3D.softConvexShoeMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addCGTButterfly(on root: SCNNode) {
        if root.childNode(withName: "htCGTButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCGTButterfly"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<2 {
            let b = GeometryKit3D.softConvexShoeMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCGTStone(on root: SCNNode) {
        if root.childNode(withName: "htCGTStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCGTStone"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let st = GeometryKit3D.softConvexShoeMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCGTSoil(on root: SCNNode) {
        if root.childNode(withName: "htCGTSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCGTSoil"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softConvexShoeMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCGTCloth(on root: SCNNode) {
        if root.childNode(withName: "htCGTCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCGTCloth"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softConvexShoeMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCGTBase(on root: SCNNode) {
        if root.childNode(withName: "htCGTBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCGTBase"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softConvexShoeMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCGTShadow(on root: SCNNode) {
        if root.childNode(withName: "htCGTShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCGTShadow"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softConvexShoeMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftConvexShoeMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
