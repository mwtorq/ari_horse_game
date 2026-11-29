import SceneKit
import UIKit

/// Soft HT SoftBootZipBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftBootZipBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addIFFBlooms(on: root)
        addIFFStems(on: root)
        addIFFLeaves(on: root)
        addIFFBees(on: root)
        addIFFDew(on: root)
        addIFFGrass(on: root)
        addIFFButterfly(on: root)
        addIFFStone(on: root)
        addIFFSoil(on: root)
        addIFFCloth(on: root)
        addIFFBase(on: root)
        addIFFShadow(on: root)
        polishSoftBootZipBarnMossCrestMaterials(on: root)
    }

    private static func addIFFBlooms(on root: SCNNode) {
        if root.childNode(withName: "htIFFBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIFFBlooms"
        let p = WorldCoords3D.place(.house)
        for i in 0..<8 {
            let b = GeometryKit3D.softBootZipBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIFFStems(on root: SCNNode) {
        if root.childNode(withName: "htIFFStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIFFStems"
        let p = WorldCoords3D.place(.house)
        for i in 0..<8 {
            let st = GeometryKit3D.softBootZipBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIFFLeaves(on root: SCNNode) {
        if root.childNode(withName: "htIFFLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIFFLeaves"
        let p = WorldCoords3D.place(.house)
        for i in 0..<5 {
            let l = GeometryKit3D.softBootZipBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addIFFBees(on root: SCNNode) {
        if root.childNode(withName: "htIFFBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIFFBees"
        let p = WorldCoords3D.place(.house)
        for i in 0..<3 {
            let b = GeometryKit3D.softBootZipBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIFFDew(on root: SCNNode) {
        if root.childNode(withName: "htIFFDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIFFDew"
        let p = WorldCoords3D.place(.house)
        for i in 0..<4 {
            let d = GeometryKit3D.softBootZipBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addIFFGrass(on root: SCNNode) {
        if root.childNode(withName: "htIFFGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIFFGrass"
        let p = WorldCoords3D.place(.house)
        for i in 0..<5 {
            let g = GeometryKit3D.softBootZipBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addIFFButterfly(on root: SCNNode) {
        if root.childNode(withName: "htIFFButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIFFButterfly"
        let p = WorldCoords3D.place(.house)
        for i in 0..<2 {
            let b = GeometryKit3D.softBootZipBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIFFStone(on root: SCNNode) {
        if root.childNode(withName: "htIFFStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIFFStone"
        let p = WorldCoords3D.place(.house)
        for i in 0..<3 {
            let st = GeometryKit3D.softBootZipBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIFFSoil(on root: SCNNode) {
        if root.childNode(withName: "htIFFSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIFFSoil"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softBootZipBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIFFCloth(on root: SCNNode) {
        if root.childNode(withName: "htIFFCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIFFCloth"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softBootZipBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIFFBase(on root: SCNNode) {
        if root.childNode(withName: "htIFFBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIFFBase"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softBootZipBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIFFShadow(on root: SCNNode) {
        if root.childNode(withName: "htIFFShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIFFShadow"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softBootZipBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftBootZipBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
