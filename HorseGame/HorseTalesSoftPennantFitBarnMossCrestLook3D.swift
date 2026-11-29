import SceneKit
import UIKit

/// Soft HT SoftPennantFitBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftPennantFitBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addIVOBlooms(on: root)
        addIVOStems(on: root)
        addIVOLeaves(on: root)
        addIVOBees(on: root)
        addIVODew(on: root)
        addIVOGrass(on: root)
        addIVOButterfly(on: root)
        addIVOStone(on: root)
        addIVOSoil(on: root)
        addIVOCloth(on: root)
        addIVOBase(on: root)
        addIVOShadow(on: root)
        polishSoftPennantFitBarnMossCrestMaterials(on: root)
    }

    private static func addIVOBlooms(on root: SCNNode) {
        if root.childNode(withName: "htIVOBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIVOBlooms"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let b = GeometryKit3D.softPennantFitBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIVOStems(on root: SCNNode) {
        if root.childNode(withName: "htIVOStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIVOStems"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let st = GeometryKit3D.softPennantFitBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIVOLeaves(on root: SCNNode) {
        if root.childNode(withName: "htIVOLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIVOLeaves"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let l = GeometryKit3D.softPennantFitBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addIVOBees(on root: SCNNode) {
        if root.childNode(withName: "htIVOBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIVOBees"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let b = GeometryKit3D.softPennantFitBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIVODew(on root: SCNNode) {
        if root.childNode(withName: "htIVODew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIVODew"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<4 {
            let d = GeometryKit3D.softPennantFitBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addIVOGrass(on root: SCNNode) {
        if root.childNode(withName: "htIVOGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIVOGrass"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let g = GeometryKit3D.softPennantFitBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addIVOButterfly(on root: SCNNode) {
        if root.childNode(withName: "htIVOButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIVOButterfly"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<2 {
            let b = GeometryKit3D.softPennantFitBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIVOStone(on root: SCNNode) {
        if root.childNode(withName: "htIVOStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIVOStone"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let st = GeometryKit3D.softPennantFitBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIVOSoil(on root: SCNNode) {
        if root.childNode(withName: "htIVOSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIVOSoil"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softPennantFitBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIVOCloth(on root: SCNNode) {
        if root.childNode(withName: "htIVOCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIVOCloth"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softPennantFitBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIVOBase(on root: SCNNode) {
        if root.childNode(withName: "htIVOBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIVOBase"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softPennantFitBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIVOShadow(on root: SCNNode) {
        if root.childNode(withName: "htIVOShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIVOShadow"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softPennantFitBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftPennantFitBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
