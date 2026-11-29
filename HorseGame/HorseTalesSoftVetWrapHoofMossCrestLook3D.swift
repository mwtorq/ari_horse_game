import SceneKit
import UIKit

/// Soft HT SoftVetWrapHoofMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftVetWrapHoofMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addFBIBlooms(on: root)
        addFBIStems(on: root)
        addFBILeaves(on: root)
        addFBIBees(on: root)
        addFBIDew(on: root)
        addFBIGrass(on: root)
        addFBIButterfly(on: root)
        addFBIStone(on: root)
        addFBISoil(on: root)
        addFBICloth(on: root)
        addFBIBase(on: root)
        addFBIShadow(on: root)
        polishSoftVetWrapHoofMossCrestMaterials(on: root)
    }

    private static func addFBIBlooms(on root: SCNNode) {
        if root.childNode(withName: "htFBIBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFBIBlooms"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let b = GeometryKit3D.softVetWrapHoofMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFBIStems(on root: SCNNode) {
        if root.childNode(withName: "htFBIStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFBIStems"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let st = GeometryKit3D.softVetWrapHoofMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFBILeaves(on root: SCNNode) {
        if root.childNode(withName: "htFBILeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFBILeaves"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let l = GeometryKit3D.softVetWrapHoofMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addFBIBees(on root: SCNNode) {
        if root.childNode(withName: "htFBIBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFBIBees"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let b = GeometryKit3D.softVetWrapHoofMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFBIDew(on root: SCNNode) {
        if root.childNode(withName: "htFBIDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFBIDew"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<4 {
            let d = GeometryKit3D.softVetWrapHoofMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addFBIGrass(on root: SCNNode) {
        if root.childNode(withName: "htFBIGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFBIGrass"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let g = GeometryKit3D.softVetWrapHoofMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addFBIButterfly(on root: SCNNode) {
        if root.childNode(withName: "htFBIButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFBIButterfly"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<2 {
            let b = GeometryKit3D.softVetWrapHoofMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFBIStone(on root: SCNNode) {
        if root.childNode(withName: "htFBIStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFBIStone"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let st = GeometryKit3D.softVetWrapHoofMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFBISoil(on root: SCNNode) {
        if root.childNode(withName: "htFBISoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFBISoil"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softVetWrapHoofMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFBICloth(on root: SCNNode) {
        if root.childNode(withName: "htFBICloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFBICloth"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softVetWrapHoofMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFBIBase(on root: SCNNode) {
        if root.childNode(withName: "htFBIBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFBIBase"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softVetWrapHoofMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFBIShadow(on root: SCNNode) {
        if root.childNode(withName: "htFBIShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFBIShadow"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softVetWrapHoofMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftVetWrapHoofMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
