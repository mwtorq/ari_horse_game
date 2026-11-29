import SceneKit
import UIKit

/// Soft HT SoftStrapTagBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftStrapTagBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addKNSBlooms(on: root)
        addKNSStems(on: root)
        addKNSLeaves(on: root)
        addKNSBees(on: root)
        addKNSDew(on: root)
        addKNSGrass(on: root)
        addKNSButterfly(on: root)
        addKNSStone(on: root)
        addKNSSoil(on: root)
        addKNSCloth(on: root)
        addKNSBase(on: root)
        addKNSShadow(on: root)
        polishSoftStrapTagBarnMossCrestMaterials(on: root)
    }

    private static func addKNSBlooms(on root: SCNNode) {
        if root.childNode(withName: "htKNSBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKNSBlooms"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let b = GeometryKit3D.softStrapTagBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKNSStems(on root: SCNNode) {
        if root.childNode(withName: "htKNSStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKNSStems"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let st = GeometryKit3D.softStrapTagBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addKNSLeaves(on root: SCNNode) {
        if root.childNode(withName: "htKNSLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKNSLeaves"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let l = GeometryKit3D.softStrapTagBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addKNSBees(on root: SCNNode) {
        if root.childNode(withName: "htKNSBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKNSBees"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let b = GeometryKit3D.softStrapTagBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKNSDew(on root: SCNNode) {
        if root.childNode(withName: "htKNSDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKNSDew"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<4 {
            let d = GeometryKit3D.softStrapTagBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addKNSGrass(on root: SCNNode) {
        if root.childNode(withName: "htKNSGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKNSGrass"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let g = GeometryKit3D.softStrapTagBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addKNSButterfly(on root: SCNNode) {
        if root.childNode(withName: "htKNSButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKNSButterfly"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<2 {
            let b = GeometryKit3D.softStrapTagBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKNSStone(on root: SCNNode) {
        if root.childNode(withName: "htKNSStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKNSStone"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let st = GeometryKit3D.softStrapTagBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addKNSSoil(on root: SCNNode) {
        if root.childNode(withName: "htKNSSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKNSSoil"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softStrapTagBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKNSCloth(on root: SCNNode) {
        if root.childNode(withName: "htKNSCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKNSCloth"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softStrapTagBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKNSBase(on root: SCNNode) {
        if root.childNode(withName: "htKNSBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKNSBase"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softStrapTagBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKNSShadow(on root: SCNNode) {
        if root.childNode(withName: "htKNSShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKNSShadow"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softStrapTagBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftStrapTagBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
