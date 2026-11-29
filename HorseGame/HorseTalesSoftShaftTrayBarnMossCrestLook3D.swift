import SceneKit
import UIKit

/// Soft HT SoftShaftTrayBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftShaftTrayBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addKHABlooms(on: root)
        addKHAStems(on: root)
        addKHALeaves(on: root)
        addKHABees(on: root)
        addKHADew(on: root)
        addKHAGrass(on: root)
        addKHAButterfly(on: root)
        addKHAStone(on: root)
        addKHASoil(on: root)
        addKHACloth(on: root)
        addKHABase(on: root)
        addKHAShadow(on: root)
        polishSoftShaftTrayBarnMossCrestMaterials(on: root)
    }

    private static func addKHABlooms(on root: SCNNode) {
        if root.childNode(withName: "htKHABlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKHABlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softShaftTrayBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKHAStems(on root: SCNNode) {
        if root.childNode(withName: "htKHAStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKHAStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softShaftTrayBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addKHALeaves(on root: SCNNode) {
        if root.childNode(withName: "htKHALeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKHALeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softShaftTrayBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addKHABees(on root: SCNNode) {
        if root.childNode(withName: "htKHABees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKHABees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softShaftTrayBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKHADew(on root: SCNNode) {
        if root.childNode(withName: "htKHADew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKHADew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softShaftTrayBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addKHAGrass(on root: SCNNode) {
        if root.childNode(withName: "htKHAGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKHAGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softShaftTrayBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addKHAButterfly(on root: SCNNode) {
        if root.childNode(withName: "htKHAButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKHAButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softShaftTrayBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKHAStone(on root: SCNNode) {
        if root.childNode(withName: "htKHAStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKHAStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softShaftTrayBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addKHASoil(on root: SCNNode) {
        if root.childNode(withName: "htKHASoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKHASoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softShaftTrayBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKHACloth(on root: SCNNode) {
        if root.childNode(withName: "htKHACloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKHACloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softShaftTrayBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKHABase(on root: SCNNode) {
        if root.childNode(withName: "htKHABase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKHABase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softShaftTrayBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKHAShadow(on root: SCNNode) {
        if root.childNode(withName: "htKHAShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKHAShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softShaftTrayBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftShaftTrayBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
