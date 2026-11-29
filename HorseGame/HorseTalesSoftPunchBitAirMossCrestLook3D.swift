import SceneKit
import UIKit

/// Soft HT SoftPunchBitAirMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftPunchBitAirMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addELIBlooms(on: root)
        addELIStems(on: root)
        addELILeaves(on: root)
        addELIBees(on: root)
        addELIDew(on: root)
        addELIGrass(on: root)
        addELIButterfly(on: root)
        addELIStone(on: root)
        addELISoil(on: root)
        addELICloth(on: root)
        addELIBase(on: root)
        addELIShadow(on: root)
        polishSoftPunchBitAirMossCrestMaterials(on: root)
    }

    private static func addELIBlooms(on root: SCNNode) {
        if root.childNode(withName: "htELIBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htELIBlooms"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let b = GeometryKit3D.softPunchBitAirMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addELIStems(on root: SCNNode) {
        if root.childNode(withName: "htELIStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htELIStems"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let st = GeometryKit3D.softPunchBitAirMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addELILeaves(on root: SCNNode) {
        if root.childNode(withName: "htELILeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htELILeaves"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let l = GeometryKit3D.softPunchBitAirMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addELIBees(on root: SCNNode) {
        if root.childNode(withName: "htELIBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htELIBees"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let b = GeometryKit3D.softPunchBitAirMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addELIDew(on root: SCNNode) {
        if root.childNode(withName: "htELIDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htELIDew"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<4 {
            let d = GeometryKit3D.softPunchBitAirMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addELIGrass(on root: SCNNode) {
        if root.childNode(withName: "htELIGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htELIGrass"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let g = GeometryKit3D.softPunchBitAirMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addELIButterfly(on root: SCNNode) {
        if root.childNode(withName: "htELIButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htELIButterfly"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<2 {
            let b = GeometryKit3D.softPunchBitAirMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addELIStone(on root: SCNNode) {
        if root.childNode(withName: "htELIStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htELIStone"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let st = GeometryKit3D.softPunchBitAirMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addELISoil(on root: SCNNode) {
        if root.childNode(withName: "htELISoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htELISoil"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softPunchBitAirMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addELICloth(on root: SCNNode) {
        if root.childNode(withName: "htELICloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htELICloth"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softPunchBitAirMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addELIBase(on root: SCNNode) {
        if root.childNode(withName: "htELIBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htELIBase"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softPunchBitAirMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addELIShadow(on root: SCNNode) {
        if root.childNode(withName: "htELIShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htELIShadow"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softPunchBitAirMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftPunchBitAirMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
