import SceneKit
import UIKit

/// Soft HT SoftPrimerGunMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftPrimerGunMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addEOGBlooms(on: root)
        addEOGStems(on: root)
        addEOGLeaves(on: root)
        addEOGBees(on: root)
        addEOGDew(on: root)
        addEOGGrass(on: root)
        addEOGButterfly(on: root)
        addEOGStone(on: root)
        addEOGSoil(on: root)
        addEOGCloth(on: root)
        addEOGBase(on: root)
        addEOGShadow(on: root)
        polishSoftPrimerGunMossCrestMaterials(on: root)
    }

    private static func addEOGBlooms(on root: SCNNode) {
        if root.childNode(withName: "htEOGBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEOGBlooms"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let b = GeometryKit3D.softPrimerGunMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEOGStems(on root: SCNNode) {
        if root.childNode(withName: "htEOGStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEOGStems"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let st = GeometryKit3D.softPrimerGunMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEOGLeaves(on root: SCNNode) {
        if root.childNode(withName: "htEOGLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEOGLeaves"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let l = GeometryKit3D.softPrimerGunMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addEOGBees(on root: SCNNode) {
        if root.childNode(withName: "htEOGBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEOGBees"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let b = GeometryKit3D.softPrimerGunMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEOGDew(on root: SCNNode) {
        if root.childNode(withName: "htEOGDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEOGDew"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<4 {
            let d = GeometryKit3D.softPrimerGunMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addEOGGrass(on root: SCNNode) {
        if root.childNode(withName: "htEOGGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEOGGrass"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let g = GeometryKit3D.softPrimerGunMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addEOGButterfly(on root: SCNNode) {
        if root.childNode(withName: "htEOGButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEOGButterfly"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<2 {
            let b = GeometryKit3D.softPrimerGunMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEOGStone(on root: SCNNode) {
        if root.childNode(withName: "htEOGStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEOGStone"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let st = GeometryKit3D.softPrimerGunMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEOGSoil(on root: SCNNode) {
        if root.childNode(withName: "htEOGSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEOGSoil"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softPrimerGunMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEOGCloth(on root: SCNNode) {
        if root.childNode(withName: "htEOGCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEOGCloth"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softPrimerGunMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEOGBase(on root: SCNNode) {
        if root.childNode(withName: "htEOGBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEOGBase"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softPrimerGunMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEOGShadow(on root: SCNNode) {
        if root.childNode(withName: "htEOGShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEOGShadow"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softPrimerGunMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftPrimerGunMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
