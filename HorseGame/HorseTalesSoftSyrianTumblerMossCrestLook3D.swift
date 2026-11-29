import SceneKit
import UIKit

/// Soft HT SoftSyrianTumblerMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftSyrianTumblerMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addBRIBlooms(on: root)
        addBRIStems(on: root)
        addBRILeaves(on: root)
        addBRIBees(on: root)
        addBRIDew(on: root)
        addBRIGrass(on: root)
        addBRIButterfly(on: root)
        addBRIStone(on: root)
        addBRISoil(on: root)
        addBRICloth(on: root)
        addBRIBase(on: root)
        addBRIShadow(on: root)
        polishSoftSyrianTumblerMossCrestMaterials(on: root)
    }

    private static func addBRIBlooms(on root: SCNNode) {
        if root.childNode(withName: "htBRIBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBRIBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softSyrianTumblerMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBRIStems(on root: SCNNode) {
        if root.childNode(withName: "htBRIStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBRIStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softSyrianTumblerMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBRILeaves(on root: SCNNode) {
        if root.childNode(withName: "htBRILeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBRILeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softSyrianTumblerMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addBRIBees(on root: SCNNode) {
        if root.childNode(withName: "htBRIBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBRIBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softSyrianTumblerMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBRIDew(on root: SCNNode) {
        if root.childNode(withName: "htBRIDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBRIDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softSyrianTumblerMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addBRIGrass(on root: SCNNode) {
        if root.childNode(withName: "htBRIGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBRIGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softSyrianTumblerMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addBRIButterfly(on root: SCNNode) {
        if root.childNode(withName: "htBRIButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBRIButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softSyrianTumblerMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBRIStone(on root: SCNNode) {
        if root.childNode(withName: "htBRIStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBRIStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softSyrianTumblerMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBRISoil(on root: SCNNode) {
        if root.childNode(withName: "htBRISoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBRISoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softSyrianTumblerMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBRICloth(on root: SCNNode) {
        if root.childNode(withName: "htBRICloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBRICloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softSyrianTumblerMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBRIBase(on root: SCNNode) {
        if root.childNode(withName: "htBRIBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBRIBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softSyrianTumblerMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBRIShadow(on root: SCNNode) {
        if root.childNode(withName: "htBRIShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBRIShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softSyrianTumblerMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftSyrianTumblerMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
