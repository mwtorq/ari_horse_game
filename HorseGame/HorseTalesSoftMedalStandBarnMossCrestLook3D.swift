import SceneKit
import UIKit

/// Soft HT SoftMedalStandBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftMedalStandBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addIREBlooms(on: root)
        addIREStems(on: root)
        addIRELeaves(on: root)
        addIREBees(on: root)
        addIREDew(on: root)
        addIREGrass(on: root)
        addIREButterfly(on: root)
        addIREStone(on: root)
        addIRESoil(on: root)
        addIRECloth(on: root)
        addIREBase(on: root)
        addIREShadow(on: root)
        polishSoftMedalStandBarnMossCrestMaterials(on: root)
    }

    private static func addIREBlooms(on root: SCNNode) {
        if root.childNode(withName: "htIREBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIREBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softMedalStandBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIREStems(on root: SCNNode) {
        if root.childNode(withName: "htIREStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIREStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softMedalStandBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIRELeaves(on root: SCNNode) {
        if root.childNode(withName: "htIRELeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIRELeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softMedalStandBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addIREBees(on root: SCNNode) {
        if root.childNode(withName: "htIREBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIREBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softMedalStandBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIREDew(on root: SCNNode) {
        if root.childNode(withName: "htIREDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIREDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softMedalStandBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addIREGrass(on root: SCNNode) {
        if root.childNode(withName: "htIREGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIREGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softMedalStandBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addIREButterfly(on root: SCNNode) {
        if root.childNode(withName: "htIREButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIREButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softMedalStandBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIREStone(on root: SCNNode) {
        if root.childNode(withName: "htIREStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIREStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softMedalStandBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIRESoil(on root: SCNNode) {
        if root.childNode(withName: "htIRESoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIRESoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softMedalStandBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIRECloth(on root: SCNNode) {
        if root.childNode(withName: "htIRECloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIRECloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softMedalStandBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIREBase(on root: SCNNode) {
        if root.childNode(withName: "htIREBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIREBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softMedalStandBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIREShadow(on root: SCNNode) {
        if root.childNode(withName: "htIREShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIREShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softMedalStandBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftMedalStandBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
