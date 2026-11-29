import SceneKit
import UIKit

/// Soft HT SoftBitRingMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftBitRingMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addIycBlooms(on: root)
        addIycStems(on: root)
        addIycLeaves(on: root)
        addIycBees(on: root)
        addIycDew(on: root)
        addIycGrass(on: root)
        addIycButterfly(on: root)
        addIycStone(on: root)
        addIycSoil(on: root)
        addIycCloth(on: root)
        addIycBase(on: root)
        addIycShadow(on: root)
        polishSoftBitRingMossCrestMaterials(on: root)
    }

    private static func addIycBlooms(on root: SCNNode) {
        if root.childNode(withName: "htIycBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIycBlooms"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let b = GeometryKit3D.softBitRingMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIycStems(on root: SCNNode) {
        if root.childNode(withName: "htIycStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIycStems"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let st = GeometryKit3D.softBitRingMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIycLeaves(on root: SCNNode) {
        if root.childNode(withName: "htIycLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIycLeaves"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let l = GeometryKit3D.softBitRingMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addIycBees(on root: SCNNode) {
        if root.childNode(withName: "htIycBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIycBees"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let b = GeometryKit3D.softBitRingMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIycDew(on root: SCNNode) {
        if root.childNode(withName: "htIycDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIycDew"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<4 {
            let d = GeometryKit3D.softBitRingMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addIycGrass(on root: SCNNode) {
        if root.childNode(withName: "htIycGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIycGrass"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let g = GeometryKit3D.softBitRingMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addIycButterfly(on root: SCNNode) {
        if root.childNode(withName: "htIycButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIycButterfly"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<2 {
            let b = GeometryKit3D.softBitRingMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIycStone(on root: SCNNode) {
        if root.childNode(withName: "htIycStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIycStone"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let st = GeometryKit3D.softBitRingMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIycSoil(on root: SCNNode) {
        if root.childNode(withName: "htIycSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIycSoil"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softBitRingMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIycCloth(on root: SCNNode) {
        if root.childNode(withName: "htIycCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIycCloth"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softBitRingMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIycBase(on root: SCNNode) {
        if root.childNode(withName: "htIycBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIycBase"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softBitRingMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIycShadow(on root: SCNNode) {
        if root.childNode(withName: "htIycShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIycShadow"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softBitRingMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftBitRingMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
