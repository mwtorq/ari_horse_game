import SceneKit
import UIKit

/// Soft HT SoftDentalImpressionMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftDentalImpressionMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addCJIBlooms(on: root)
        addCJIStems(on: root)
        addCJILeaves(on: root)
        addCJIBees(on: root)
        addCJIDew(on: root)
        addCJIGrass(on: root)
        addCJIButterfly(on: root)
        addCJIStone(on: root)
        addCJISoil(on: root)
        addCJICloth(on: root)
        addCJIBase(on: root)
        addCJIShadow(on: root)
        polishSoftDentalImpressionMossCrestMaterials(on: root)
    }

    private static func addCJIBlooms(on root: SCNNode) {
        if root.childNode(withName: "htCJIBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCJIBlooms"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let b = GeometryKit3D.softDentalImpressionMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCJIStems(on root: SCNNode) {
        if root.childNode(withName: "htCJIStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCJIStems"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let st = GeometryKit3D.softDentalImpressionMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCJILeaves(on root: SCNNode) {
        if root.childNode(withName: "htCJILeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCJILeaves"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let l = GeometryKit3D.softDentalImpressionMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addCJIBees(on root: SCNNode) {
        if root.childNode(withName: "htCJIBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCJIBees"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let b = GeometryKit3D.softDentalImpressionMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCJIDew(on root: SCNNode) {
        if root.childNode(withName: "htCJIDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCJIDew"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<4 {
            let d = GeometryKit3D.softDentalImpressionMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addCJIGrass(on root: SCNNode) {
        if root.childNode(withName: "htCJIGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCJIGrass"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let g = GeometryKit3D.softDentalImpressionMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addCJIButterfly(on root: SCNNode) {
        if root.childNode(withName: "htCJIButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCJIButterfly"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<2 {
            let b = GeometryKit3D.softDentalImpressionMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCJIStone(on root: SCNNode) {
        if root.childNode(withName: "htCJIStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCJIStone"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let st = GeometryKit3D.softDentalImpressionMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCJISoil(on root: SCNNode) {
        if root.childNode(withName: "htCJISoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCJISoil"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softDentalImpressionMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCJICloth(on root: SCNNode) {
        if root.childNode(withName: "htCJICloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCJICloth"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softDentalImpressionMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCJIBase(on root: SCNNode) {
        if root.childNode(withName: "htCJIBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCJIBase"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softDentalImpressionMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCJIShadow(on root: SCNNode) {
        if root.childNode(withName: "htCJIShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCJIShadow"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softDentalImpressionMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftDentalImpressionMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
