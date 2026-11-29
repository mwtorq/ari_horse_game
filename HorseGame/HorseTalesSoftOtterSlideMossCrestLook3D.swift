import SceneKit
import UIKit

/// Soft HT SoftOtterSlideMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftOtterSlideMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addPisBlooms(on: root)
        addPisStems(on: root)
        addPisLeaves(on: root)
        addPisBees(on: root)
        addPisDew(on: root)
        addPisGrass(on: root)
        addPisButterfly(on: root)
        addPisStone(on: root)
        addPisSoil(on: root)
        addPisCloth(on: root)
        addPisBase(on: root)
        addPisShadow(on: root)
        polishSoftOtterSlideMossCrestMaterials(on: root)
    }

    private static func addPisBlooms(on root: SCNNode) {
        if root.childNode(withName: "htPisBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPisBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.softOtterSlideMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addPisStems(on root: SCNNode) {
        if root.childNode(withName: "htPisStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPisStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.softOtterSlideMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addPisLeaves(on root: SCNNode) {
        if root.childNode(withName: "htPisLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPisLeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.softOtterSlideMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addPisBees(on root: SCNNode) {
        if root.childNode(withName: "htPisBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPisBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.softOtterSlideMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addPisDew(on root: SCNNode) {
        if root.childNode(withName: "htPisDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPisDew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.softOtterSlideMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addPisGrass(on root: SCNNode) {
        if root.childNode(withName: "htPisGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPisGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.softOtterSlideMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addPisButterfly(on root: SCNNode) {
        if root.childNode(withName: "htPisButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPisButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.softOtterSlideMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addPisStone(on root: SCNNode) {
        if root.childNode(withName: "htPisStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPisStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.softOtterSlideMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addPisSoil(on root: SCNNode) {
        if root.childNode(withName: "htPisSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPisSoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softOtterSlideMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addPisCloth(on root: SCNNode) {
        if root.childNode(withName: "htPisCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPisCloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softOtterSlideMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addPisBase(on root: SCNNode) {
        if root.childNode(withName: "htPisBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPisBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softOtterSlideMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addPisShadow(on root: SCNNode) {
        if root.childNode(withName: "htPisShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPisShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softOtterSlideMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftOtterSlideMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
