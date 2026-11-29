import SceneKit
import UIKit

/// Soft HT SoftWormerGunMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftWormerGunMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addBAYBlooms(on: root)
        addBAYStems(on: root)
        addBAYLeaves(on: root)
        addBAYBees(on: root)
        addBAYDew(on: root)
        addBAYGrass(on: root)
        addBAYButterfly(on: root)
        addBAYStone(on: root)
        addBAYSoil(on: root)
        addBAYCloth(on: root)
        addBAYBase(on: root)
        addBAYShadow(on: root)
        polishSoftWormerGunMossCrestMaterials(on: root)
    }

    private static func addBAYBlooms(on root: SCNNode) {
        if root.childNode(withName: "htBAYBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBAYBlooms"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let b = GeometryKit3D.softWormerGunMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBAYStems(on root: SCNNode) {
        if root.childNode(withName: "htBAYStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBAYStems"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let st = GeometryKit3D.softWormerGunMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBAYLeaves(on root: SCNNode) {
        if root.childNode(withName: "htBAYLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBAYLeaves"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let l = GeometryKit3D.softWormerGunMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addBAYBees(on root: SCNNode) {
        if root.childNode(withName: "htBAYBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBAYBees"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let b = GeometryKit3D.softWormerGunMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBAYDew(on root: SCNNode) {
        if root.childNode(withName: "htBAYDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBAYDew"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<4 {
            let d = GeometryKit3D.softWormerGunMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addBAYGrass(on root: SCNNode) {
        if root.childNode(withName: "htBAYGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBAYGrass"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let g = GeometryKit3D.softWormerGunMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addBAYButterfly(on root: SCNNode) {
        if root.childNode(withName: "htBAYButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBAYButterfly"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<2 {
            let b = GeometryKit3D.softWormerGunMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBAYStone(on root: SCNNode) {
        if root.childNode(withName: "htBAYStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBAYStone"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let st = GeometryKit3D.softWormerGunMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBAYSoil(on root: SCNNode) {
        if root.childNode(withName: "htBAYSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBAYSoil"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softWormerGunMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBAYCloth(on root: SCNNode) {
        if root.childNode(withName: "htBAYCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBAYCloth"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softWormerGunMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBAYBase(on root: SCNNode) {
        if root.childNode(withName: "htBAYBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBAYBase"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softWormerGunMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBAYShadow(on root: SCNNode) {
        if root.childNode(withName: "htBAYShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBAYShadow"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softWormerGunMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftWormerGunMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
