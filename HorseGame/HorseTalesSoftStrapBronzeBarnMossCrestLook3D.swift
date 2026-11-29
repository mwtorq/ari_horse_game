import SceneKit
import UIKit

/// Soft HT SoftStrapBronzeBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftStrapBronzeBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addKNIBlooms(on: root)
        addKNIStems(on: root)
        addKNILeaves(on: root)
        addKNIBees(on: root)
        addKNIDew(on: root)
        addKNIGrass(on: root)
        addKNIButterfly(on: root)
        addKNIStone(on: root)
        addKNISoil(on: root)
        addKNICloth(on: root)
        addKNIBase(on: root)
        addKNIShadow(on: root)
        polishSoftStrapBronzeBarnMossCrestMaterials(on: root)
    }

    private static func addKNIBlooms(on root: SCNNode) {
        if root.childNode(withName: "htKNIBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKNIBlooms"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let b = GeometryKit3D.softStrapBronzeBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKNIStems(on root: SCNNode) {
        if root.childNode(withName: "htKNIStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKNIStems"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let st = GeometryKit3D.softStrapBronzeBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addKNILeaves(on root: SCNNode) {
        if root.childNode(withName: "htKNILeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKNILeaves"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let l = GeometryKit3D.softStrapBronzeBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addKNIBees(on root: SCNNode) {
        if root.childNode(withName: "htKNIBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKNIBees"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let b = GeometryKit3D.softStrapBronzeBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKNIDew(on root: SCNNode) {
        if root.childNode(withName: "htKNIDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKNIDew"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<4 {
            let d = GeometryKit3D.softStrapBronzeBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addKNIGrass(on root: SCNNode) {
        if root.childNode(withName: "htKNIGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKNIGrass"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let g = GeometryKit3D.softStrapBronzeBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addKNIButterfly(on root: SCNNode) {
        if root.childNode(withName: "htKNIButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKNIButterfly"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<2 {
            let b = GeometryKit3D.softStrapBronzeBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKNIStone(on root: SCNNode) {
        if root.childNode(withName: "htKNIStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKNIStone"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let st = GeometryKit3D.softStrapBronzeBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addKNISoil(on root: SCNNode) {
        if root.childNode(withName: "htKNISoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKNISoil"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softStrapBronzeBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKNICloth(on root: SCNNode) {
        if root.childNode(withName: "htKNICloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKNICloth"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softStrapBronzeBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKNIBase(on root: SCNNode) {
        if root.childNode(withName: "htKNIBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKNIBase"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softStrapBronzeBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKNIShadow(on root: SCNNode) {
        if root.childNode(withName: "htKNIShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKNIShadow"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softStrapBronzeBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftStrapBronzeBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
