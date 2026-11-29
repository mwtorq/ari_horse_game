import SceneKit
import UIKit

/// Soft HT SoftRecoilHoseAirMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftRecoilHoseAirMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addENYBlooms(on: root)
        addENYStems(on: root)
        addENYLeaves(on: root)
        addENYBees(on: root)
        addENYDew(on: root)
        addENYGrass(on: root)
        addENYButterfly(on: root)
        addENYStone(on: root)
        addENYSoil(on: root)
        addENYCloth(on: root)
        addENYBase(on: root)
        addENYShadow(on: root)
        polishSoftRecoilHoseAirMossCrestMaterials(on: root)
    }

    private static func addENYBlooms(on root: SCNNode) {
        if root.childNode(withName: "htENYBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htENYBlooms"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let b = GeometryKit3D.softRecoilHoseAirMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addENYStems(on root: SCNNode) {
        if root.childNode(withName: "htENYStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htENYStems"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let st = GeometryKit3D.softRecoilHoseAirMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addENYLeaves(on root: SCNNode) {
        if root.childNode(withName: "htENYLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htENYLeaves"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let l = GeometryKit3D.softRecoilHoseAirMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addENYBees(on root: SCNNode) {
        if root.childNode(withName: "htENYBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htENYBees"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let b = GeometryKit3D.softRecoilHoseAirMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addENYDew(on root: SCNNode) {
        if root.childNode(withName: "htENYDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htENYDew"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<4 {
            let d = GeometryKit3D.softRecoilHoseAirMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addENYGrass(on root: SCNNode) {
        if root.childNode(withName: "htENYGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htENYGrass"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let g = GeometryKit3D.softRecoilHoseAirMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addENYButterfly(on root: SCNNode) {
        if root.childNode(withName: "htENYButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htENYButterfly"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<2 {
            let b = GeometryKit3D.softRecoilHoseAirMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addENYStone(on root: SCNNode) {
        if root.childNode(withName: "htENYStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htENYStone"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let st = GeometryKit3D.softRecoilHoseAirMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addENYSoil(on root: SCNNode) {
        if root.childNode(withName: "htENYSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htENYSoil"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softRecoilHoseAirMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addENYCloth(on root: SCNNode) {
        if root.childNode(withName: "htENYCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htENYCloth"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softRecoilHoseAirMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addENYBase(on root: SCNNode) {
        if root.childNode(withName: "htENYBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htENYBase"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softRecoilHoseAirMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addENYShadow(on root: SCNNode) {
        if root.childNode(withName: "htENYShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htENYShadow"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softRecoilHoseAirMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftRecoilHoseAirMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
