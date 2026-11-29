import SceneKit
import UIKit

/// Soft HT SoftWesternBootHoofMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftWesternBootHoofMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addFCSBlooms(on: root)
        addFCSStems(on: root)
        addFCSLeaves(on: root)
        addFCSBees(on: root)
        addFCSDew(on: root)
        addFCSGrass(on: root)
        addFCSButterfly(on: root)
        addFCSStone(on: root)
        addFCSSoil(on: root)
        addFCSCloth(on: root)
        addFCSBase(on: root)
        addFCSShadow(on: root)
        polishSoftWesternBootHoofMossCrestMaterials(on: root)
    }

    private static func addFCSBlooms(on root: SCNNode) {
        if root.childNode(withName: "htFCSBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFCSBlooms"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let b = GeometryKit3D.softWesternBootHoofMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFCSStems(on root: SCNNode) {
        if root.childNode(withName: "htFCSStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFCSStems"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let st = GeometryKit3D.softWesternBootHoofMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFCSLeaves(on root: SCNNode) {
        if root.childNode(withName: "htFCSLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFCSLeaves"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let l = GeometryKit3D.softWesternBootHoofMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addFCSBees(on root: SCNNode) {
        if root.childNode(withName: "htFCSBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFCSBees"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let b = GeometryKit3D.softWesternBootHoofMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFCSDew(on root: SCNNode) {
        if root.childNode(withName: "htFCSDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFCSDew"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<4 {
            let d = GeometryKit3D.softWesternBootHoofMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addFCSGrass(on root: SCNNode) {
        if root.childNode(withName: "htFCSGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFCSGrass"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let g = GeometryKit3D.softWesternBootHoofMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addFCSButterfly(on root: SCNNode) {
        if root.childNode(withName: "htFCSButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFCSButterfly"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<2 {
            let b = GeometryKit3D.softWesternBootHoofMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFCSStone(on root: SCNNode) {
        if root.childNode(withName: "htFCSStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFCSStone"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let st = GeometryKit3D.softWesternBootHoofMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFCSSoil(on root: SCNNode) {
        if root.childNode(withName: "htFCSSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFCSSoil"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softWesternBootHoofMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFCSCloth(on root: SCNNode) {
        if root.childNode(withName: "htFCSCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFCSCloth"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softWesternBootHoofMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFCSBase(on root: SCNNode) {
        if root.childNode(withName: "htFCSBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFCSBase"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softWesternBootHoofMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFCSShadow(on root: SCNNode) {
        if root.childNode(withName: "htFCSShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFCSShadow"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softWesternBootHoofMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftWesternBootHoofMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
