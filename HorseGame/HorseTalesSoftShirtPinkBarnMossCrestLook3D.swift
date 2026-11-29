import SceneKit
import UIKit

/// Soft HT SoftShirtPinkBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftShirtPinkBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addILABlooms(on: root)
        addILAStems(on: root)
        addILALeaves(on: root)
        addILABees(on: root)
        addILADew(on: root)
        addILAGrass(on: root)
        addILAButterfly(on: root)
        addILAStone(on: root)
        addILASoil(on: root)
        addILACloth(on: root)
        addILABase(on: root)
        addILAShadow(on: root)
        polishSoftShirtPinkBarnMossCrestMaterials(on: root)
    }

    private static func addILABlooms(on root: SCNNode) {
        if root.childNode(withName: "htILABlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htILABlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softShirtPinkBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addILAStems(on root: SCNNode) {
        if root.childNode(withName: "htILAStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htILAStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softShirtPinkBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addILALeaves(on root: SCNNode) {
        if root.childNode(withName: "htILALeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htILALeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softShirtPinkBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addILABees(on root: SCNNode) {
        if root.childNode(withName: "htILABees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htILABees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softShirtPinkBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addILADew(on root: SCNNode) {
        if root.childNode(withName: "htILADew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htILADew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softShirtPinkBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addILAGrass(on root: SCNNode) {
        if root.childNode(withName: "htILAGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htILAGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softShirtPinkBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addILAButterfly(on root: SCNNode) {
        if root.childNode(withName: "htILAButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htILAButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softShirtPinkBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addILAStone(on root: SCNNode) {
        if root.childNode(withName: "htILAStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htILAStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softShirtPinkBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addILASoil(on root: SCNNode) {
        if root.childNode(withName: "htILASoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htILASoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softShirtPinkBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addILACloth(on root: SCNNode) {
        if root.childNode(withName: "htILACloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htILACloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softShirtPinkBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addILABase(on root: SCNNode) {
        if root.childNode(withName: "htILABase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htILABase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softShirtPinkBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addILAShadow(on root: SCNNode) {
        if root.childNode(withName: "htILAShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htILAShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softShirtPinkBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftShirtPinkBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
