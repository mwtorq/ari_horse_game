import SceneKit
import UIKit

/// Soft HT SoftCompassLanyardMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftCompassLanyardMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addCieBlooms(on: root)
        addCieStems(on: root)
        addCieLeaves(on: root)
        addCieBees(on: root)
        addCieDew(on: root)
        addCieGrass(on: root)
        addCieButterfly(on: root)
        addCieStone(on: root)
        addCieSoil(on: root)
        addCieCloth(on: root)
        addCieBase(on: root)
        addCieShadow(on: root)
        polishSoftCompassLanyardMossCrestMaterials(on: root)
    }

    private static func addCieBlooms(on root: SCNNode) {
        if root.childNode(withName: "htCieBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCieBlooms"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let b = GeometryKit3D.softCompassLanyardMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCieStems(on root: SCNNode) {
        if root.childNode(withName: "htCieStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCieStems"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let st = GeometryKit3D.softCompassLanyardMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCieLeaves(on root: SCNNode) {
        if root.childNode(withName: "htCieLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCieLeaves"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let l = GeometryKit3D.softCompassLanyardMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addCieBees(on root: SCNNode) {
        if root.childNode(withName: "htCieBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCieBees"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let b = GeometryKit3D.softCompassLanyardMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCieDew(on root: SCNNode) {
        if root.childNode(withName: "htCieDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCieDew"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<4 {
            let d = GeometryKit3D.softCompassLanyardMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addCieGrass(on root: SCNNode) {
        if root.childNode(withName: "htCieGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCieGrass"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let g = GeometryKit3D.softCompassLanyardMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addCieButterfly(on root: SCNNode) {
        if root.childNode(withName: "htCieButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCieButterfly"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<2 {
            let b = GeometryKit3D.softCompassLanyardMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCieStone(on root: SCNNode) {
        if root.childNode(withName: "htCieStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCieStone"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let st = GeometryKit3D.softCompassLanyardMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCieSoil(on root: SCNNode) {
        if root.childNode(withName: "htCieSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCieSoil"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softCompassLanyardMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCieCloth(on root: SCNNode) {
        if root.childNode(withName: "htCieCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCieCloth"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softCompassLanyardMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCieBase(on root: SCNNode) {
        if root.childNode(withName: "htCieBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCieBase"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softCompassLanyardMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCieShadow(on root: SCNNode) {
        if root.childNode(withName: "htCieShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCieShadow"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softCompassLanyardMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftCompassLanyardMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
