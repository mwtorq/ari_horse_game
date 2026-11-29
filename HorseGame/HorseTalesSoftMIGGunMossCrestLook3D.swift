import SceneKit
import UIKit

/// Soft HT SoftMIGGunMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftMIGGunMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addEIABlooms(on: root)
        addEIAStems(on: root)
        addEIALeaves(on: root)
        addEIABees(on: root)
        addEIADew(on: root)
        addEIAGrass(on: root)
        addEIAButterfly(on: root)
        addEIAStone(on: root)
        addEIASoil(on: root)
        addEIACloth(on: root)
        addEIABase(on: root)
        addEIAShadow(on: root)
        polishSoftMIGGunMossCrestMaterials(on: root)
    }

    private static func addEIABlooms(on root: SCNNode) {
        if root.childNode(withName: "htEIABlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEIABlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softMIGGunMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEIAStems(on root: SCNNode) {
        if root.childNode(withName: "htEIAStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEIAStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softMIGGunMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEIALeaves(on root: SCNNode) {
        if root.childNode(withName: "htEIALeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEIALeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softMIGGunMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addEIABees(on root: SCNNode) {
        if root.childNode(withName: "htEIABees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEIABees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softMIGGunMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEIADew(on root: SCNNode) {
        if root.childNode(withName: "htEIADew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEIADew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softMIGGunMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addEIAGrass(on root: SCNNode) {
        if root.childNode(withName: "htEIAGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEIAGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softMIGGunMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addEIAButterfly(on root: SCNNode) {
        if root.childNode(withName: "htEIAButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEIAButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softMIGGunMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEIAStone(on root: SCNNode) {
        if root.childNode(withName: "htEIAStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEIAStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softMIGGunMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEIASoil(on root: SCNNode) {
        if root.childNode(withName: "htEIASoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEIASoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softMIGGunMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEIACloth(on root: SCNNode) {
        if root.childNode(withName: "htEIACloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEIACloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softMIGGunMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEIABase(on root: SCNNode) {
        if root.childNode(withName: "htEIABase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEIABase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softMIGGunMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEIAShadow(on root: SCNNode) {
        if root.childNode(withName: "htEIAShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEIAShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softMIGGunMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftMIGGunMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
